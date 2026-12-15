begin;

-- Salt-okunur RPC'ler için kilitsiz hesap ve yönetici doğrulama yardımcıları.
-- Yazma RPC'leri mevcut require_account / require_admin / lock_owned kilit sırasını korur.
create function doksana_game.require_account_read(p_hash text) returns uuid
language plpgsql stable set search_path = '' as $$
declare player uuid;
begin
  select g.id into player
  from doksana_game.guests g
  join doksana_auth.accounts a on a.player_id = g.id
  where g.session_hash = p_hash;
  if not found then
    raise insufficient_privilege using message = 'Hesap girişi gerekli.';
  end if;
  return player;
end;
$$;

create function doksana_admin.require_admin_read(p_hash text) returns uuid
language plpgsql stable set search_path = '' as $$
declare player uuid;
begin
  player := doksana_game.require_account_read(p_hash);
  perform 1 from doksana_admin.members where player_id = player;
  if not found then
    raise insufficient_privilege using message = 'Yönetici yetkisi gerekli.';
  end if;
  return player;
end;
$$;

create or replace function public.doksana_profile(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid;
begin
  player := doksana_game.require_account_read(p_hash);
  return jsonb_build_object('nickname', (select display_name from doksana_auth.profiles where player_id = player));
end;
$$;

create or replace function public.doksana_my_rank(p_hash text, p_day date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid; context jsonb; item record;
begin
  player := doksana_game.require_account_read(p_hash);
  context := doksana_game.leaderboard_context(p_day);
  if not (context->>'available')::boolean then
    return jsonb_build_object('eligible', false, 'reason', context->'reason', 'play_date', context->'play_date');
  end if;
  if not (context->>'ready')::boolean then
    return jsonb_build_object('eligible', false, 'reason', 'updating', 'play_date', context->'play_date');
  end if;
  if not exists (select 1 from doksana_auth.profiles where player_id = player) then
    return jsonb_build_object('eligible', false, 'reason', 'nickname', 'play_date', context->'play_date');
  end if;
  select * into item from doksana_game.ranked_players((context->>'publication_id')::uuid) where player_id = player;
  if not found then
    return jsonb_build_object('eligible', false, 'reason', 'not_finished', 'play_date', context->'play_date');
  end if;
  return jsonb_build_object('eligible', true, 'play_date', context->'play_date',
    'rank', item.rank, 'nickname', item.nickname, 'total_points', item.total_points);
end;
$$;

-- İki aşamalı tur okuması: süre dolumu veya özet yazımı gerekmiyorsa satır kilidi almaz.
create or replace function public.doksana_get_round(p_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.rounds; at_time timestamptz; needs_reconcile boolean;
begin
  select r.* into item
  from doksana_game.rounds r
  join doksana_game.guests g on g.id = r.guest_id
  where r.id = p_round
    and g.session_hash = p_hash
    and (
      r.mode = 'official'
      or (r.mode = 'practice' and exists (select 1 from doksana_auth.accounts a where a.player_id = r.guest_id))
    );
  if not found then
    raise insufficient_privilege using message = 'Tur bulunamadı.';
  end if;

  at_time := clock_timestamp();
  needs_reconcile := not exists (select 1 from doksana_game.completed_results c where c.round_id = p_round)
    and (
      exists (
        select 1 from doksana_game.round_questions q
        where q.round_id = p_round
          and q.status in ('ready', 'active')
          and (at_time >= item.closes_at or (q.status = 'active' and at_time >= q.deadline))
      )
      or (
        select count(*) = 5 and coalesce(bool_and(q.status in ('goal', 'expired')), false)
        from doksana_game.round_questions q
        where q.round_id = p_round
      )
    );

  if not needs_reconcile then
    return doksana_game.snapshot(p_round, at_time);
  end if;

  perform doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(p_round, at_time);
  return doksana_game.snapshot(p_round, at_time);
end;
$$;

create or replace function public.doksana_archive(p_hash text, p_before date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid; today date; publication doksana_game.daily_publications; official_key uuid; active_key uuid;
  days jsonb := '[]'; previous_day date; next_day date; count_days integer := 0;
begin
  player := doksana_game.require_account_read(p_hash);
  today := (clock_timestamp() at time zone 'Europe/Istanbul')::date;
  for publication in select * from doksana_game.daily_publications
    where status = 'published' and play_date < least(today, coalesce(p_before, today))
    order by play_date desc limit 21 loop
    count_days := count_days + 1;
    if count_days = 21 then next_day := previous_day; exit; end if;
    select id into official_key from doksana_game.rounds
      where guest_id = player and publication_id = publication.id and mode = 'official';
    if official_key is not null
      and not exists (select 1 from doksana_game.official_results where round_id = official_key) then
      perform public.doksana_get_round(p_hash, official_key);
    end if;
    select r.id into active_key from doksana_game.rounds r
      where r.guest_id = player and r.publication_id = publication.id and r.mode = 'practice'
        and not exists (select 1 from doksana_game.practice_results result where result.round_id = r.id)
      order by r.created_at desc, r.id desc limit 1;
    if active_key is not null then
      perform public.doksana_get_round(p_hash, active_key);
      if exists (select 1 from doksana_game.practice_results where round_id = active_key) then active_key := null; end if;
    end if;
    days := days || jsonb_build_array(jsonb_build_object(
      'play_date', publication.play_date,
      'is_demo', publication.is_demo,
      'official_result', (select jsonb_build_object('total_points', total_points, 'completed_at', completed_at) from doksana_game.official_results where round_id = official_key),
      'best_practice', (select jsonb_build_object('total_points', best_points, 'completed_at', best_completed_at) from doksana_game.archive_summaries where player_id = player and publication_id = publication.id),
      'last_practice', (select jsonb_build_object('total_points', last_points, 'completed_at', last_completed_at) from doksana_game.archive_summaries where player_id = player and publication_id = publication.id),
      'active_round_id', active_key));
    previous_day := publication.play_date;
  end loop;
  return jsonb_build_object('days', days, 'next_before', next_day, 'server_now', clock_timestamp());
end;
$$;

create or replace function doksana_admin.read_before_matching(p_hash text, p_view text, p_id uuid, p_cursor text) returns jsonb
language plpgsql set search_path = '' as $$
declare result jsonb;
begin
  perform doksana_admin.require_admin_read(p_hash);
  case p_view
  when 'status' then return jsonb_build_object('admin', true);
  when 'detail' then
    result := doksana_admin.version_detail(p_id);
    if result is null then raise insufficient_privilege using message = 'Soru bulunamadı.'; end if;
    return result;
  when 'list' then
    return (with page as (select q.key, q.topic, v.id, v.prompt, v.revision, v.editor_revision, v.status
      from doksana_content.questions q cross join lateral (select * from doksana_content.question_versions where question_key = q.key order by revision desc limit 1) v
      where p_cursor is null or q.key > p_cursor order by q.key limit 21)
      select jsonb_build_object('items', coalesce((select jsonb_agg(row_to_json(item) order by key) from (select * from page order by key limit 20) item), '[]'::jsonb),
        'next', case when (select count(*) from page) > 20 then (select key from page order by key offset 19 limit 1) end));
  when 'calendar' then
    if p_cursor is not null and p_cursor !~ '^\d{4}-\d{2}-\d{2}$' then raise invalid_parameter_value; end if;
    return (with page as (select p.id, p.play_date, p.status, p.is_demo, p.revision, p.scoring_version, p.opens_at, p.closes_at,
      case when p.status = 'draft' then 'draft' when clock_timestamp() < p.opens_at then 'scheduled' when clock_timestamp() < p.closes_at then 'live' else 'archive' end as phase,
      (select jsonb_agg(jsonb_build_object('position', d.position, 'version_id', d.question_version_id, 'key', v.question_key, 'prompt', v.prompt) order by d.position) from doksana_game.daily_questions d join doksana_content.question_versions v on v.id = d.question_version_id where d.publication_id = p.id) questions
      from doksana_game.daily_publications p where p_cursor is null or p.play_date < p_cursor::date order by p.play_date desc limit 21)
      select jsonb_build_object('items', coalesce((select jsonb_agg(row_to_json(item) order by play_date desc) from (select * from page order by play_date desc limit 20) item), '[]'::jsonb),
        'next', case when (select count(*) from page) > 20 then (select play_date::text from page order by play_date desc offset 19 limit 1) end, 'server_now', clock_timestamp()));
  when 'audit' then
    if p_cursor is not null and p_cursor !~ '^[0-9]{1,18}$' then raise invalid_parameter_value; end if;
    return (with page as (select a.id, a.action, a.target_id, a.before_value, a.after_value, a.reason, a.created_at,
      coalesce(p.display_name, case when a.action in ('role_grant', 'role_revoke') then 'Veritabanı yöneticisi' when a.actor is null then 'Silinmiş yönetici' else 'Yönetici' end) as actor_name
      from doksana_admin.audit a left join doksana_auth.profiles p on p.player_id = a.actor
      where p_cursor is null or a.id < p_cursor::bigint order by a.id desc limit 21)
      select jsonb_build_object('items', coalesce((select jsonb_agg(row_to_json(item) order by id desc) from (select * from page order by id desc limit 20) item), '[]'::jsonb),
        'next', case when (select count(*) from page) > 20 then (select id::text from page order by id desc offset 19 limit 1) end));
  else raise invalid_parameter_value;
  end case;
end;
$$;

create or replace function public.doksana_admin_dashboard(p_hash text, p_day date default null) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz; today date; selected_day date; day_start timestamptz; day_end timestamptz;
begin
  perform doksana_admin.require_admin_read(p_hash);
  at_time := clock_timestamp();
  today := (at_time at time zone 'Europe/Istanbul')::date;
  selected_day := coalesce(p_day, today);
  if selected_day > today or selected_day < date '0001-01-01' then
    raise sqlstate 'PT400' using message = 'Tarih bugünden sonra veya geçersiz olamaz.';
  end if;
  day_start := selected_day::timestamp at time zone 'Europe/Istanbul';
  day_end := (selected_day + 1)::timestamp at time zone 'Europe/Istanbul';

  return (
    with real_rounds as materialized (
      select r.id, r.guest_id, r.mode, r.publication_id, r.created_at, r.closes_at, p.play_date,
        exists (select 1 from doksana_auth.accounts a where a.player_id = r.guest_id) as registered
      from doksana_game.rounds r join doksana_game.daily_publications p on p.id = r.publication_id
      where r.mode in ('official', 'practice') and p.status = 'published' and not p.is_demo
    ), observed_questions as materialized (
      select q.*, case when q.status = 'goal' then 'goal'
        when q.status = 'expired' or at_time >= r.closes_at or at_time >= q.deadline then 'expired'
        else q.status end as observed_status
      from doksana_game.round_questions q join real_rounds r on r.id = q.round_id
    ), question_stats as (
      select q.round_id, min(q.started_at) as first_started,
        count(*) = 5 and bool_and(q.observed_status in ('goal', 'expired')) as completed,
        coalesce(sum(q.points), 0) as points,
        coalesce(bool_or((q.started_at >= day_start and q.started_at < day_end)
          or (q.finalized_at >= day_start and q.finalized_at < day_end)), false) as active_on_day
      from observed_questions q group by q.round_id
    ), round_stats as materialized (
      select r.*, s.first_started, coalesce(s.completed, false) as completed,
        coalesce(s.points, 0) as points, coalesce(s.active_on_day, false) as active_on_day
      from real_rounds r left join question_stats s on s.round_id = r.id
    ), daily_official as materialized (
      select * from round_stats where mode = 'official' and play_date = selected_day
    ), daily_players as (
      select guest_id, bool_or(registered) as registered from round_stats
      where (mode = 'official' and play_date = selected_day)
        or (mode = 'practice' and ((created_at >= day_start and created_at < day_end) or active_on_day))
      group by guest_id
    ), finished as materialized (
      select * from daily_official where first_started is not null and completed
    )
    select jsonb_build_object(
      'checked_at', at_time, 'today', today, 'play_date', selected_day,
      'totals', jsonb_build_object(
        'registered_users', (select count(*) from doksana_auth.accounts),
        'guest_players', (select count(distinct guest_id) from real_rounds where not registered),
        'games_started', (select count(*) from round_stats where first_started is not null),
        'official_started', (select count(*) from round_stats where mode = 'official' and first_started is not null),
        'practice_started', (select count(*) from round_stats where mode = 'practice' and first_started is not null)),
      'daily', jsonb_build_object(
        'registered_players', (select count(*) from daily_players where registered),
        'guest_players', (select count(*) from daily_players where not registered),
        'new_registrations', (select count(*) from doksana_auth.accounts where created_at >= day_start and created_at < day_end),
        'opened', (select count(*) from daily_official),
        'started', (select count(*) from daily_official where first_started is not null),
        'completed', (select count(*) from finished),
        'in_progress', (select count(*) from daily_official where first_started is not null and not completed),
        'practice_started', (select count(*) from round_stats where mode = 'practice' and first_started >= day_start and first_started < day_end)),
      'scores', (select jsonb_build_object('total', coalesce(sum(points), 0), 'average', round(avg(points), 2),
        'minimum', min(points), 'maximum', max(points)) from finished),
      'distribution', (select jsonb_agg(jsonb_build_object('label', b.label, 'count',
        (select count(*) from finished f where f.points between b.low and b.high)) order by b.low)
        from (values (0, 0, '0'), (1, 100, '1–100'), (101, 200, '101–200'), (201, 300, '201–300'), (301, 400, '301–400'), (401, 500, '401–500')) b(low, high, label)),
      'questions', coalesce((select jsonb_agg(jsonb_build_object('position', d.position, 'prompt', v.prompt,
          'started', s.started, 'finalized', s.finalized, 'goals', s.goals, 'points', s.points, 'average', s.average) order by d.position)
        from doksana_game.daily_publications p join doksana_game.daily_questions d on d.publication_id = p.id
        join doksana_content.question_versions v on v.id = d.question_version_id
        cross join lateral (
          select count(*) filter (where q.started_at is not null) as started,
            count(*) filter (where q.observed_status in ('goal', 'expired')) as finalized,
            count(*) filter (where q.observed_status = 'goal') as goals,
            coalesce(sum(q.points), 0) as points,
            round(avg(q.points) filter (where q.observed_status in ('goal', 'expired')), 2) as average
          from observed_questions q join daily_official r on r.id = q.round_id
          where r.first_started is not null and q.position = d.position
        ) s
        where p.play_date = selected_day and p.status = 'published' and not p.is_demo), '[]'::jsonb)
    )
  );
end;
$$;

create or replace function public.doksana_admin_matching_detail(p_hash text, p_id uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
begin
  perform doksana_admin.require_admin_read(p_hash);
  if not exists (select 1 from doksana_content.question_versions where id = p_id) then raise insufficient_privilege; end if;
  return doksana_admin.version_detail(p_id);
end;
$$;

create or replace function public.doksana_operations(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare today date := (clock_timestamp() at time zone 'Europe/Istanbul')::date;
begin
  perform doksana_admin.require_admin_read(p_hash);
  return jsonb_build_object(
    'checked_at', clock_timestamp(),
    'database_bytes', pg_database_size(current_database()),
    'expired_submissions', (select count(*) from (select 1 from doksana_game.submissions where expires_at <= clock_timestamp() limit 1001) s),
    'overdue_guests', (select count(*) from (select 1 from doksana_game.guests g where last_seen_at <= clock_timestamp() - interval '30 days'
      and not exists (select 1 from doksana_auth.accounts a where a.player_id = g.id) limit 1001) s),
    'pending_deletions', (select count(*) from (select 1 from doksana_auth.deletions limit 1001) s),
    'closed_rounds', (select count(*) from (select 1 from doksana_game.rounds r where mode = 'official' and closes_at <= clock_timestamp()
      and not exists (select 1 from doksana_game.official_results o where o.round_id = r.id) limit 1001) s),
    'missing_days', (select coalesce(jsonb_agg(today + n order by n), '[]'::jsonb) from generate_series(0, 7) n
      where not exists (select 1 from doksana_game.daily_publications p where p.play_date = today + n and p.status = 'published' and not p.is_demo)),
    'tasks', (select jsonb_agg(jsonb_build_object('task', job.name, 'completed_at', completed_at, 'remaining', coalesce(remaining, false)) order by job.name)
      from unnest(array['schedule', 'close_official', 'retention', 'rates', 'guests']) as job(name)
      left join lateral (select r.completed_at, r.remaining from doksana_ops.runs r where r.task = job.name order by r.completed_at desc limit 1) latest on true)
  );
end;
$$;

create or replace function public.doksana_admin_preview(p_hash text, p_id uuid, p_text text) returns jsonb
language plpgsql security definer set search_path = '' as $$
begin
  perform doksana_admin.require_admin_read(p_hash);
  if p_text is null or length(p_text) not between 1 and 120 then raise invalid_parameter_value; end if;
  if not exists (select 1 from doksana_content.question_versions where id = p_id) then raise insufficient_privilege; end if;
  return (with matched as materialized (select * from doksana_content.match_answers(p_id, p_text))
    select jsonb_build_object('normalized', doksana_content.normalize_answer(p_text), 'matcher_version', 'tolerant-v2',
      'outcome', case when exists (select 1 from matched) then 'goal' else 'wrong' end,
      'matches', coalesce((select jsonb_agg(jsonb_build_object('answer', a.display_name, 'points', a.points, 'side', a.goal_side,
        'selected', m.rank = 1, 'match_kind', m.match_kind, 'distance', m.distance) order by m.rank)
        from matched m join doksana_content.answers a on a.id = m.answer_id), '[]'::jsonb)));
end;
$$;

revoke all on function doksana_game.require_account_read(text) from public, anon, authenticated, service_role;
revoke all on function doksana_admin.require_admin_read(text),
  doksana_admin.read_before_matching(text, text, uuid, text) from public, anon, authenticated, service_role;

revoke all on function public.doksana_profile(text), public.doksana_my_rank(text, date),
  public.doksana_get_round(text, uuid), public.doksana_archive(text, date),
  public.doksana_admin_dashboard(text, date), public.doksana_admin_matching_detail(text, uuid),
  public.doksana_operations(text), public.doksana_admin_preview(text, uuid, text)
  from public, anon, authenticated;
grant execute on function public.doksana_profile(text), public.doksana_my_rank(text, date),
  public.doksana_get_round(text, uuid), public.doksana_archive(text, date),
  public.doksana_admin_dashboard(text, date), public.doksana_admin_matching_detail(text, uuid),
  public.doksana_operations(text), public.doksana_admin_preview(text, uuid, text)
  to service_role;

notify pgrst, 'reload schema';
commit;
