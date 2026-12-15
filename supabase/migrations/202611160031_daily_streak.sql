begin;

-- Tek sorguda oyuncunun resmî (demo dışı) günlük serisini Europe/Istanbul günlerine göre hesaplar.
create function doksana_game.streak_summary(p_player uuid, at_time timestamptz)
returns jsonb language sql stable set search_path = '' as $$
  with today_ref as (
    select (at_time at time zone 'Europe/Istanbul')::date as today
  ),
  days as (
    select distinct p.play_date
    from doksana_game.rounds r
    join doksana_game.official_results o on o.round_id = r.id
    join doksana_game.daily_publications p on p.id = r.publication_id
    cross join today_ref t
    where r.guest_id = p_player
      and r.mode = 'official'
      and p.status = 'published'
      and not p.is_demo
      and p.play_date <= t.today
  ),
  grouped as (
    select play_date,
      play_date - (row_number() over (order by play_date))::integer as grp
    from days
  ),
  runs as (
    select max(play_date) as end_date,
      count(*)::integer as length
    from grouped
    group by grp
  ),
  summary as (
    select
      coalesce(max(r.length) filter (where r.end_date >= t.today - 1 and r.end_date <= t.today), 0) as current_streak,
      coalesce(max(r.length), 0) as best_streak,
      max(r.end_date) as last_play_date
    from today_ref t
    left join runs r on true
  )
  select jsonb_build_object(
    'current_streak', current_streak,
    'best_streak', best_streak,
    'last_play_date', last_play_date
  )
  from summary;
$$;

create or replace function doksana_game.snapshot(p_round uuid, at_time timestamptz)
returns jsonb language sql stable set search_path = '' as $$
  select jsonb_build_object('id', r.id, 'mode', r.mode, 'is_demo', p.is_demo,
    'publication_id', p.id, 'publication_revision', p.revision, 'scoring_version', p.scoring_version,
    'play_date', p.play_date, 'opens_at', p.opens_at, 'closes_at', r.closes_at, 'server_now', at_time,
    'status', case when result.round_id is null then 'in_progress' else 'completed' end,
    'completed_at', result.completed_at, 'total_points', coalesce(result.total_points,
      (select sum(points) from doksana_game.round_questions where round_id = r.id)), 'revision', r.revision,
    'questions', (select jsonb_agg(jsonb_build_object('position', q.position, 'status', q.status,
      'prompt', case when q.started_at is not null then v.prompt end,
      'scope_note', case when q.started_at is not null then v.scope_note end,
      'started_at', q.started_at, 'deadline', q.deadline, 'points', q.points, 'revision', q.revision,
      'answer', a.display_name, 'tier', a.rarity_tier, 'side', a.goal_side) order by q.position)
      from doksana_game.round_questions q join doksana_content.question_versions v on v.id = q.question_version_id
      left join doksana_content.answers a on a.id = q.accepted_answer_id where q.round_id = r.id))
    || case when r.mode = 'official'
      then jsonb_build_object('streak', doksana_game.streak_summary(r.guest_id, at_time))
      else '{}'::jsonb end
  from doksana_game.rounds r join doksana_game.daily_publications p on p.id = r.publication_id
    left join doksana_game.completed_results result on result.round_id = r.id where r.id = p_round;
$$;

create function public.doksana_streak(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid; at_time timestamptz := clock_timestamp();
begin
  if p_hash is null or p_hash !~ '^[a-f0-9]{64}$' then
    raise sqlstate 'PT400' using message = 'Geçersiz kimlik.';
  end if;
  select id into player from doksana_game.guests where session_hash = p_hash;
  if not found then
    return jsonb_build_object('current_streak', 0, 'best_streak', 0, 'last_play_date', null);
  end if;
  return doksana_game.streak_summary(player, at_time);
end;
$$;

create or replace function public.doksana_profile(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid; streak jsonb;
begin
  player := doksana_game.require_account(p_hash);
  streak := doksana_game.streak_summary(player, clock_timestamp());
  return jsonb_build_object(
    'nickname', (select display_name from doksana_auth.profiles where player_id = player),
    'current_streak', (streak->>'current_streak')::integer,
    'best_streak', (streak->>'best_streak')::integer
  );
end;
$$;

create or replace function public.doksana_set_nickname(p_hash text, p_nickname text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid; name text; streak jsonb;
begin
  player := doksana_game.require_account(p_hash);
  name := btrim(normalize(p_nickname, NFC));
  if name is null or length(name) not between 3 and 24 or name collate "C" !~ '^[A-Za-z0-9_ÇĞİÖŞÜçğıöşü]+$' then
    raise sqlstate 'PT400' using message = 'Takma ad 3–24 karakter olmalı; Türkçe harf, rakam ve alt çizgi kullanılabilir.';
  end if;
  insert into doksana_auth.profiles as p(player_id, display_name) values(player, name)
    on conflict(player_id) do update set display_name = excluded.display_name, updated_at = clock_timestamp()
    where p.display_name is distinct from excluded.display_name;
  streak := doksana_game.streak_summary(player, clock_timestamp());
  return jsonb_build_object(
    'nickname', name,
    'current_streak', (streak->>'current_streak')::integer,
    'best_streak', (streak->>'best_streak')::integer
  );
exception when unique_violation then
  raise sqlstate 'PT409' using message = 'Bu takma ad kullanılıyor. Başka bir ad seçin.';
end;
$$;

revoke all on function doksana_game.streak_summary(uuid, timestamptz) from public, anon, authenticated, service_role;
revoke all on function public.doksana_streak(text) from public, anon, authenticated;
grant execute on function public.doksana_streak(text) to service_role;
notify pgrst, 'reload schema';
commit;
