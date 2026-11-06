begin;
alter table doksana_game.rounds drop constraint rounds_mode_check, drop constraint rounds_check;
alter table doksana_game.rounds alter column closes_at drop not null;
alter table doksana_game.rounds add column open_request_id uuid;
alter table doksana_game.rounds add check (mode in ('prototype','official','practice'));
alter table doksana_game.rounds add check (
  (mode='prototype' and prototype_version_id is not null and publication_id is null and closes_at is not null and open_request_id is null)
  or (mode='official' and prototype_version_id is null and publication_id is not null and closes_at is not null and open_request_id is null)
  or (mode='practice' and prototype_version_id is null and publication_id is not null and closes_at is null and open_request_id is not null));
create unique index one_practice_request on doksana_game.rounds(guest_id,open_request_id) where mode='practice';
create index practice_history on doksana_game.rounds(guest_id,publication_id,created_at desc,id desc) where mode='practice';
create table doksana_game.practice_results (
  round_id uuid primary key references doksana_game.rounds(id) on delete cascade,
  total_points smallint not null check (total_points between 0 and 500 and total_points % 20=0),
  completed_at timestamptz not null
);
create table doksana_game.archive_summaries (
  player_id uuid not null references doksana_game.guests(id) on delete cascade,
  publication_id uuid not null references doksana_game.daily_publications(id) on delete restrict,
  best_points smallint not null check (best_points between 0 and 500 and best_points % 20=0),
  best_completed_at timestamptz not null,
  last_points smallint not null check (last_points between 0 and 500 and last_points % 20=0),
  last_completed_at timestamptz not null,
  primary key(player_id,publication_id)
);
create index on doksana_game.archive_summaries(publication_id);
alter table doksana_game.practice_results enable row level security;
alter table doksana_game.archive_summaries enable row level security;
revoke all on doksana_game.practice_results,doksana_game.archive_summaries from public,anon,authenticated,service_role;
create view doksana_game.completed_results as
  select * from doksana_game.official_results union all select * from doksana_game.practice_results;
revoke all on doksana_game.completed_results from public,anon,authenticated,service_role;
create trigger guard_practice_result before update on doksana_game.practice_results
  for each row execute function doksana_game.guard_official_result();
create function doksana_game.guard_result_mode() returns trigger language plpgsql set search_path='' as $$
begin
  if not exists (select 1 from doksana_game.rounds where id=new.round_id
    and mode=case when tg_table_name='official_results' then 'official' else 'practice' end) then
    raise exception 'Sonuç türü turla eşleşmiyor.';
  end if;
  return new;
end;
$$;
create trigger official_result_mode before insert on doksana_game.official_results
  for each row execute function doksana_game.guard_result_mode();
create trigger practice_result_mode before insert on doksana_game.practice_results
  for each row execute function doksana_game.guard_result_mode();

-- Oyuncu kilidi açma/claim işlemleriyle aynı sıradadır; istemci UUID'si kabul edilmez.
create function doksana_game.require_account(p_hash text) returns uuid language plpgsql set search_path='' as $$
declare player uuid;
begin
  select g.id into player from doksana_game.guests g join doksana_auth.accounts a on a.player_id=g.id
    where g.session_hash=p_hash for update of g;
  if not found then raise insufficient_privilege using message='Hesap girişi gerekli.'; end if;
  return player;
end;
$$;

create or replace function doksana_game.lock_owned(p_hash text, p_round uuid)
returns doksana_game.rounds language plpgsql set search_path = '' as $$
declare item doksana_game.rounds;
begin
  select r.* into item from doksana_game.rounds r join doksana_game.guests g on g.id = r.guest_id
    where r.id = p_round and g.session_hash = p_hash and (r.mode = 'official' or (r.mode = 'practice' and exists
      (select 1 from doksana_auth.accounts a where a.player_id = r.guest_id))) for update of r;
  if not found then raise insufficient_privilege using message = 'Tur bulunamadı.'; end if;
  -- Bütün girişler önce turu, sonra soruları kilitler; saat bu kilitlerden sonra alınır.
  perform 1 from doksana_game.round_questions where round_id = p_round order by position for update;
  return item;
end;
$$;

create or replace function doksana_game.reconcile_round(p_round uuid, at_time timestamptz)
returns void language plpgsql set search_path = '' as $$
declare changed integer; item doksana_game.rounds; completed doksana_game.practice_results;
begin
  update doksana_game.round_questions q set status = 'expired', finalized_at = at_time, revision = q.revision + 1
    from doksana_game.rounds r where r.id = p_round and q.round_id = r.id and q.status in ('ready', 'active')
      and (at_time >= r.closes_at or (q.status = 'active' and at_time >= q.deadline));
  get diagnostics changed = row_count;
  if changed > 0 then update doksana_game.rounds set revision = revision + 1 where id = p_round; end if;
  select * into item from doksana_game.rounds where id=p_round;
  if item.mode='official' then
  -- Toplam eklenmez: beş nihai kayıttan türetilen tek özet, tekrar çağrıda değişmez.
  insert into doksana_game.official_results(round_id, total_points, completed_at)
    select p_round, sum(points), max(finalized_at) from doksana_game.round_questions
    where round_id = p_round having count(*) = 5 and bool_and(status in ('goal', 'expired'))
    on conflict (round_id) do nothing;
  elsif item.mode='practice' then
    insert into doksana_game.practice_results(round_id,total_points,completed_at)
      select p_round,sum(points),max(finalized_at) from doksana_game.round_questions where round_id=p_round
      having count(*)=5 and bool_and(status in ('goal','expired')) on conflict(round_id) do nothing
      returning * into completed;
    if found then
      insert into doksana_game.archive_summaries as s(player_id,publication_id,best_points,best_completed_at,last_points,last_completed_at)
        values(item.guest_id,item.publication_id,completed.total_points,completed.completed_at,completed.total_points,completed.completed_at)
        on conflict(player_id,publication_id) do update set
          best_points=greatest(s.best_points,excluded.best_points),
          best_completed_at=case when excluded.best_points>s.best_points then excluded.best_completed_at else s.best_completed_at end,
          last_points=case when excluded.last_completed_at>=s.last_completed_at then excluded.last_points else s.last_points end,
          last_completed_at=greatest(s.last_completed_at,excluded.last_completed_at);
    end if;
  end if;
end;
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
  from doksana_game.rounds r join doksana_game.daily_publications p on p.id = r.publication_id
    left join doksana_game.completed_results result on result.round_id = r.id where r.id = p_round;
$$;

create function public.doksana_open_practice(p_hash text,p_day date,p_request uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare player uuid; publication doksana_game.daily_publications; round_key uuid; at_time timestamptz;
begin
  player:=doksana_game.require_account(p_hash);
  at_time:=clock_timestamp();
  if p_day is null or p_day >= (at_time at time zone 'Europe/Istanbul')::date then
    raise insufficient_privilege using message='Arşiv yalnız biten günleri açar.';
  end if;
  if p_request is null then raise sqlstate 'PT400' using message='İstek kimliği gerekli.'; end if;
  select * into publication from doksana_game.daily_publications where play_date=p_day and status='published';
  if not found then raise insufficient_privilege using message='Arşiv günü bulunamadı.'; end if;
  select id into round_key from doksana_game.rounds where guest_id=player and mode='practice' and open_request_id=p_request;
  if found then
    if not exists(select 1 from doksana_game.rounds where id=round_key and publication_id=publication.id) then
      raise sqlstate 'PT409' using message='İstek başka gün için kullanılmış.';
    end if;
  else
    insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id)
      values(player,'practice',publication.id,null,p_request) returning id into round_key;
    insert into doksana_game.round_questions(round_id,position,question_version_id)
      select round_key,position,question_version_id from doksana_game.daily_questions where publication_id=publication.id;
  end if;
  perform doksana_game.lock_owned(p_hash,round_key);
  at_time:=clock_timestamp();
  perform doksana_game.reconcile_round(round_key,at_time);
  return doksana_game.snapshot(round_key,at_time);
end;
$$;

create function public.doksana_archive(p_hash text,p_before date) returns jsonb
language plpgsql security definer set search_path='' as $$
declare player uuid; today date; publication doksana_game.daily_publications; official_key uuid; active_key uuid;
  days jsonb:='[]'; previous_day date; next_day date; count_days integer:=0;
begin
  player:=doksana_game.require_account(p_hash);
  today:=(clock_timestamp() at time zone 'Europe/Istanbul')::date;
  for publication in select * from doksana_game.daily_publications
    where status='published' and play_date<least(today,coalesce(p_before,today)) order by play_date desc limit 21 loop
    count_days:=count_days+1;
    if count_days=21 then next_day:=previous_day; exit; end if;
    select id into official_key from doksana_game.rounds where guest_id=player and publication_id=publication.id and mode='official';
    if official_key is not null then perform public.doksana_get_round(p_hash,official_key); end if;
    select r.id into active_key from doksana_game.rounds r where r.guest_id=player and r.publication_id=publication.id and r.mode='practice'
      and not exists(select 1 from doksana_game.practice_results result where result.round_id=r.id) order by r.created_at desc,r.id desc limit 1;
    if active_key is not null then
      perform public.doksana_get_round(p_hash,active_key);
      if exists(select 1 from doksana_game.practice_results where round_id=active_key) then active_key:=null; end if;
    end if;
    days:=days||jsonb_build_array(jsonb_build_object('play_date',publication.play_date,'is_demo',publication.is_demo,
      'official_result',(select jsonb_build_object('total_points',total_points,'completed_at',completed_at) from doksana_game.official_results where round_id=official_key),
      'best_practice',(select jsonb_build_object('total_points',best_points,'completed_at',best_completed_at) from doksana_game.archive_summaries where player_id=player and publication_id=publication.id),
      'last_practice',(select jsonb_build_object('total_points',last_points,'completed_at',last_completed_at) from doksana_game.archive_summaries where player_id=player and publication_id=publication.id),
      'active_round_id',active_key));
    previous_day:=publication.play_date;
  end loop;
  return jsonb_build_object('days',days,'next_before',next_day,'server_now',clock_timestamp());
end;
$$;
revoke all on all functions in schema doksana_game from public,anon,authenticated;
revoke all on function public.doksana_open_practice(text,date,uuid),public.doksana_archive(text,date) from public,anon,authenticated;
grant execute on function public.doksana_open_practice(text,date,uuid),public.doksana_archive(text,date) to service_role;
notify pgrst, 'reload schema';
commit;
