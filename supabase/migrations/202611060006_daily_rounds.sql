begin;
-- Tek soruluk prototip kayıtları korunur; resmî günlük RPC'ler yalnız official turlara erişir.
drop function public.doksana_open_round(text), public.doksana_get_round(text, uuid),
  public.doksana_start_round(text, uuid), public.doksana_answer(text, uuid, uuid, text),
  public.doksana_finish_round(text, uuid);
drop function doksana_game.lock_owned(text, uuid),
  doksana_game.snapshot(doksana_game.round_questions, timestamptz),
  doksana_game.expire_question(doksana_game.round_questions, timestamptz);
alter table doksana_game.rounds alter column prototype_version_id drop not null;
alter table doksana_game.rounds add column mode text not null default 'prototype'
  check (mode in ('prototype', 'official'));
alter table doksana_game.rounds alter column mode set default 'official';
alter table doksana_game.rounds add column publication_id uuid
  references doksana_game.daily_publications(id) on delete restrict;
alter table doksana_game.rounds add column revision integer not null default 0 check (revision >= 0);
alter table doksana_game.rounds add check (
  (mode = 'prototype' and prototype_version_id is not null and publication_id is null)
  or (mode = 'official' and prototype_version_id is null and publication_id is not null));
create unique index one_official_round on doksana_game.rounds(guest_id, publication_id) where mode = 'official';
create index on doksana_game.rounds(publication_id);

alter table doksana_game.round_questions add column position smallint not null default 1 check (position between 1 and 5);
alter table doksana_game.round_questions drop constraint round_questions_pkey;
alter table doksana_game.round_questions add primary key (round_id, position);
create unique index one_active_question on doksana_game.round_questions(round_id) where status = 'active';
alter table doksana_game.submissions add column position smallint not null default 1;
alter table doksana_game.submissions add foreign key (round_id, position)
  references doksana_game.round_questions(round_id, position) on delete cascade;
create index on doksana_game.submissions(round_id, position);

create table doksana_game.official_results (
  round_id uuid primary key references doksana_game.rounds(id) on delete cascade,
  total_points smallint not null check (total_points between 0 and 500 and total_points % 20 = 0),
  completed_at timestamptz not null
);
alter table doksana_game.official_results enable row level security;
revoke all on doksana_game.official_results from public, anon, authenticated, service_role;
create function doksana_game.guard_official_result() returns trigger
language plpgsql set search_path = '' as $$
begin
  raise exception 'Nihai tur özeti değiştirilemez.';
end;
$$;
create trigger guard_official_result before update on doksana_game.official_results
for each row execute function doksana_game.guard_official_result();

create function doksana_game.publication_at(at_time timestamptz)
returns doksana_game.daily_publications language sql stable set search_path = '' as $$
  select p from doksana_game.daily_publications p where status = 'published'
    and play_date = (at_time at time zone 'Europe/Istanbul')::date
    and opens_at <= at_time and closes_at > at_time;
$$;

create function doksana_game.lock_owned(p_hash text, p_round uuid)
returns doksana_game.rounds language plpgsql set search_path = '' as $$
declare item doksana_game.rounds;
begin
  select r.* into item from doksana_game.rounds r join doksana_game.guests g on g.id = r.guest_id
    where r.id = p_round and g.session_hash = p_hash and r.mode = 'official' for update of r;
  if not found then raise insufficient_privilege using message = 'Tur bulunamadı.'; end if;
  -- Bütün girişler önce turu, sonra soruları kilitler; saat bu kilitlerden sonra alınır.
  perform 1 from doksana_game.round_questions where round_id = p_round order by position for update;
  return item;
end;
$$;

create function doksana_game.reconcile_round(p_round uuid, at_time timestamptz)
returns void language plpgsql set search_path = '' as $$
declare changed integer;
begin
  update doksana_game.round_questions q set status = 'expired', finalized_at = at_time, revision = q.revision + 1
    from doksana_game.rounds r where r.id = p_round and q.round_id = r.id and q.status in ('ready', 'active')
      and (at_time >= r.closes_at or (q.status = 'active' and at_time >= q.deadline));
  get diagnostics changed = row_count;
  if changed > 0 then update doksana_game.rounds set revision = revision + 1 where id = p_round; end if;
  -- Toplam eklenmez: beş nihai kayıttan türetilen tek özet, tekrar çağrıda değişmez.
  insert into doksana_game.official_results(round_id, total_points, completed_at)
    select p_round, sum(points), max(finalized_at) from doksana_game.round_questions
    where round_id = p_round having count(*) = 5 and bool_and(status in ('goal', 'expired'))
    on conflict (round_id) do nothing;
end;
$$;

create function doksana_game.snapshot(p_round uuid, at_time timestamptz)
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
    left join doksana_game.official_results result on result.round_id = r.id where r.id = p_round;
$$;

create function public.doksana_today() returns jsonb
language plpgsql security definer set search_path = '' as $$
declare publication doksana_game.daily_publications; at_time timestamptz := clock_timestamp();
begin
  publication := doksana_game.publication_at(at_time);
  if publication.id is null then return jsonb_build_object('available', false); end if;
  return jsonb_build_object('available', true, 'publication_id', publication.id, 'play_date', publication.play_date,
    'publication_revision', publication.revision, 'scoring_version', publication.scoring_version,
    'is_demo', publication.is_demo, 'question_count', 5, 'opens_at', publication.opens_at,
    'closes_at', publication.closes_at, 'server_now', at_time);
end;
$$;

create function public.doksana_open_round(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare guest_key uuid; round_key uuid; publication doksana_game.daily_publications; at_time timestamptz; unfinished uuid;
begin
  if p_hash is null or p_hash !~ '^[a-f0-9]{64}$' then raise sqlstate 'PT400' using message = 'Geçersiz misafir kimliği.'; end if;
  insert into doksana_game.guests(session_hash) values (p_hash) on conflict (session_hash) do nothing;
  select id into guest_key from doksana_game.guests where session_hash = p_hash for update;
  -- Yeni günün turu açılırken önceki günlerin yarım kalan sonucu da kayda geçer.
  for unfinished in select r.id from doksana_game.rounds r where r.guest_id = guest_key and r.mode = 'official'
    and not exists (select 1 from doksana_game.official_results result where result.round_id = r.id) order by r.id loop
    perform doksana_game.lock_owned(p_hash, unfinished);
    perform doksana_game.reconcile_round(unfinished, clock_timestamp());
  end loop;
  at_time := clock_timestamp();
  publication := doksana_game.publication_at(at_time);
  if publication.id is null then raise sqlstate 'PT503' using message = 'Bugünün beşlisi hazır değil.'; end if;
  insert into doksana_game.rounds(guest_id, publication_id, closes_at)
    values (guest_key, publication.id, publication.closes_at)
    on conflict (guest_id, publication_id) where mode = 'official' do nothing;
  select id into round_key from doksana_game.rounds
    where guest_id = guest_key and publication_id = publication.id and mode = 'official';
  insert into doksana_game.round_questions(round_id, position, question_version_id)
    select round_key, position, question_version_id from doksana_game.daily_questions where publication_id = publication.id
    on conflict (round_id, position) do nothing;
  perform doksana_game.lock_owned(p_hash, round_key);
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(round_key, at_time);
  return doksana_game.snapshot(round_key, at_time);
end;
$$;

create function public.doksana_get_round(p_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz;
begin
  perform doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(p_round, at_time);
  return doksana_game.snapshot(p_round, at_time);
end;
$$;

create function public.doksana_start_round(p_hash text, p_round uuid, p_position integer) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz; closes timestamptz;
begin
  if p_position is null or p_position not between 1 and 5 then raise sqlstate 'PT400' using message = 'Soru sırası geçersiz.'; end if;
  closes := (doksana_game.lock_owned(p_hash, p_round)).closes_at;
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(p_round, at_time);
  select * into item from doksana_game.round_questions where round_id = p_round and position = p_position;
  if item.status = 'ready' then
    if exists (select 1 from doksana_game.round_questions where round_id = p_round
      and position < p_position and status in ('ready', 'active')) then
      raise sqlstate 'PT409' using message = 'Önceki soru henüz kapanmadı.';
    end if;
    update doksana_game.round_questions set status = 'active', started_at = at_time,
      deadline = least(at_time + interval '30 seconds', closes), revision = revision + 1
      where round_id = p_round and position = p_position;
    update doksana_game.rounds set revision = revision + 1 where id = p_round;
  end if;
  return doksana_game.snapshot(p_round, at_time);
end;
$$;

create function public.doksana_answer(p_hash text, p_round uuid, p_position integer, p_request uuid, p_input text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz; input_key text;
  previous doksana_game.submissions; outcome_value text; matches integer; is_ambiguous boolean;
  matched doksana_content.answers;
begin
  if p_position is null or p_position not between 1 and 5 or p_request is null
    or p_input is null or length(p_input) not between 1 and 120 then
    raise sqlstate 'PT400' using message = 'Cevap, soru sırası ve istek kimliği gerekli.';
  end if;
  perform doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(p_round, at_time);
  input_key := doksana_content.normalize_answer(p_input);
  if length(input_key) not between 1 and 120 then raise sqlstate 'PT400' using message = 'Cevap boş olamaz.'; end if;
  select * into previous from doksana_game.submissions where round_id = p_round and request_id = p_request;
  if found then
    if previous.position <> p_position or previous.normalized_key <> input_key then
      raise sqlstate 'PT409' using message = 'İstek kimliği başka soru veya cevap için kullanılmış.';
    end if;
    return jsonb_build_object('outcome', previous.outcome, 'duplicate', true, 'state', doksana_game.snapshot(p_round, at_time));
  end if;
  select * into item from doksana_game.round_questions where round_id = p_round and position = p_position;
  if item.status = 'ready' then raise sqlstate 'PT409' using message = 'Soruyu önce başlatın.'; end if;
  if item.status <> 'active' then
    return jsonb_build_object('outcome', case when item.status = 'expired' then 'expired' else 'finished' end,
      'duplicate', false, 'state', doksana_game.snapshot(p_round, at_time));
  end if;
  select count(distinct answer_id), coalesce(bool_or(ambiguous), false) into matches, is_ambiguous
    from doksana_content.answer_spellings where question_version_id = item.question_version_id
      and normalized_key = input_key and (approved or ambiguous);
  if is_ambiguous or matches > 1 then outcome_value := 'ambiguous';
  elsif matches = 0 then outcome_value := 'wrong';
  else
    outcome_value := 'goal';
    select a.* into matched from doksana_content.answers a join doksana_content.answer_spellings s on s.answer_id = a.id
      where a.question_version_id = item.question_version_id and s.normalized_key = input_key and s.approved limit 1;
  end if;
  if outcome_value = 'goal' then
    update doksana_game.round_questions set status = 'goal', accepted_answer_id = matched.id,
      points = matched.points, finalized_at = at_time, revision = revision + 1
      where round_id = p_round and position = p_position;
  else
    update doksana_game.round_questions set revision = revision + 1 where round_id = p_round and position = p_position;
  end if;
  insert into doksana_game.submissions(round_id, position, request_id, normalized_key, outcome, received_at, expires_at)
    values (p_round, p_position, p_request, input_key, outcome_value, at_time, at_time + interval '30 days');
  update doksana_game.rounds set revision = revision + 1 where id = p_round;
  perform doksana_game.reconcile_round(p_round, at_time);
  return jsonb_build_object('outcome', outcome_value, 'duplicate', false, 'state', doksana_game.snapshot(p_round, at_time));
end;
$$;

create function public.doksana_finish_round(p_hash text, p_round uuid, p_position integer) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz; state text;
begin
  if p_position is null or p_position not between 1 and 5 then raise sqlstate 'PT400' using message = 'Soru sırası geçersiz.'; end if;
  perform doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(p_round, at_time);
  select status into state from doksana_game.round_questions where round_id = p_round and position = p_position;
  if state in ('ready', 'active') then raise sqlstate 'PT409' using message = 'Süre henüz dolmadı.'; end if;
  return doksana_game.snapshot(p_round, at_time);
end;
$$;

revoke all on all functions in schema doksana_game from public;
revoke all on function public.doksana_today(), public.doksana_open_round(text), public.doksana_get_round(text, uuid),
  public.doksana_start_round(text, uuid, integer), public.doksana_answer(text, uuid, integer, uuid, text),
  public.doksana_finish_round(text, uuid, integer)
  from public, anon, authenticated;
grant execute on function public.doksana_today(), public.doksana_open_round(text), public.doksana_get_round(text, uuid),
  public.doksana_start_round(text, uuid, integer), public.doksana_answer(text, uuid, integer, uuid, text),
  public.doksana_finish_round(text, uuid, integer) to service_role;
commit;
