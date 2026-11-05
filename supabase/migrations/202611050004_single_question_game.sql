begin;
create schema doksana_game;
revoke all on schema doksana_game from public;
revoke create on schema public from public;

create table doksana_game.guests (
  id uuid primary key default gen_random_uuid(),
  session_hash text not null unique check (session_hash ~ '^[a-f0-9]{64}$'),
  created_at timestamptz not null default now()
);
create table doksana_game.prototype_config (
  singleton boolean primary key default true check (singleton),
  question_version_id uuid not null references doksana_content.question_versions(id) on delete restrict
);
create index on doksana_game.prototype_config(question_version_id);
create table doksana_game.rounds (
  id uuid primary key default gen_random_uuid(),
  guest_id uuid not null references doksana_game.guests(id) on delete cascade,
  prototype_version_id uuid not null references doksana_content.question_versions(id) on delete restrict,
  created_at timestamptz not null default clock_timestamp(),
  closes_at timestamptz not null,
  unique (guest_id, prototype_version_id)
);
create index on doksana_game.rounds(prototype_version_id);
create table doksana_game.round_questions (
  round_id uuid primary key references doksana_game.rounds(id) on delete cascade,
  question_version_id uuid not null references doksana_content.question_versions(id) on delete restrict,
  status text not null default 'ready' check (status in ('ready', 'active', 'goal', 'expired')),
  started_at timestamptz,
  deadline timestamptz,
  finalized_at timestamptz,
  accepted_answer_id uuid,
  points smallint not null default 0 check (points between 0 and 100 and points % 20 = 0),
  revision integer not null default 0 check (revision >= 0),
  foreign key (accepted_answer_id, question_version_id)
    references doksana_content.answers(id, question_version_id) on delete restrict,
  check ((status = 'goal') = (accepted_answer_id is not null)),
  check ((status in ('goal', 'expired')) = (finalized_at is not null)),
  check (status = 'goal' or points = 0),
  check (status <> 'goal' or points > 0),
  check (status <> 'ready' or (started_at is null and deadline is null)),
  check (status <> 'active' or (started_at is not null and deadline is not null)),
  check (deadline is null or (started_at is not null and deadline > started_at
    and deadline <= started_at + interval '30 seconds'))
);
create index on doksana_game.round_questions(question_version_id);
create index on doksana_game.round_questions(accepted_answer_id, question_version_id);
create table doksana_game.submissions (
  round_id uuid not null references doksana_game.rounds(id) on delete cascade,
  request_id uuid not null,
  normalized_key text not null check (length(normalized_key) between 1 and 120),
  outcome text not null check (outcome in ('wrong', 'ambiguous', 'goal')),
  received_at timestamptz not null,
  expires_at timestamptz not null,
  primary key (round_id, request_id),
  check (expires_at = received_at + interval '30 days')
);
create index on doksana_game.submissions(expires_at);

create function doksana_game.guard_final_result() returns trigger
language plpgsql set search_path = '' as $$
begin
  if old.status in ('goal', 'expired') and new is distinct from old then
    raise exception 'Nihai soru sonucu değiştirilemez.';
  end if;
  return new;
end;
$$;
create trigger guard_final_result before update on doksana_game.round_questions
for each row execute function doksana_game.guard_final_result();

create function doksana_game.lock_owned(p_hash text, p_round uuid)
returns doksana_game.round_questions language plpgsql set search_path = '' as $$
declare item doksana_game.round_questions;
begin
  select q.* into item from doksana_game.round_questions q
    join doksana_game.rounds r on r.id = q.round_id
    join doksana_game.guests g on g.id = r.guest_id
    where r.id = p_round and g.session_hash = p_hash for update of q;
  if not found then raise insufficient_privilege using message = 'Tur bulunamadı.'; end if;
  return item;
end;
$$;

create function doksana_game.expire_question(item doksana_game.round_questions, at_time timestamptz)
returns doksana_game.round_questions language plpgsql set search_path = '' as $$
begin
  if item.status in ('ready', 'active') and (
    at_time >= (select closes_at from doksana_game.rounds where id = item.round_id)
    or (item.status = 'active' and at_time >= item.deadline)) then
    update doksana_game.round_questions set status = 'expired', finalized_at = at_time,
      revision = revision + 1 where round_id = item.round_id returning * into item;
  end if;
  return item;
end;
$$;

create function doksana_game.snapshot(item doksana_game.round_questions, at_time timestamptz)
returns jsonb language sql stable set search_path = '' as $$
  select jsonb_build_object('id', item.round_id, 'mode', 'prototype', 'status', item.status,
    'prompt', case when item.started_at is not null then v.prompt end,
    'scope_note', case when item.started_at is not null then v.scope_note end,
    'started_at', item.started_at, 'deadline', item.deadline, 'closes_at', r.closes_at,
    'server_now', at_time, 'points', item.points, 'revision', item.revision,
    'answer', a.display_name, 'tier', a.rarity_tier, 'side', a.goal_side)
  from doksana_game.rounds r join doksana_content.question_versions v on v.id = item.question_version_id
    left join doksana_content.answers a on a.id = item.accepted_answer_id where r.id = item.round_id;
$$;

create function public.doksana_open_round(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare guest_key uuid; version_key uuid; round_key uuid; at_time timestamptz;
  item doksana_game.round_questions;
begin
  if p_hash is null or p_hash !~ '^[a-f0-9]{64}$' then raise sqlstate 'PT400' using message = 'Geçersiz misafir kimliği.'; end if;
  select v.id into version_key from doksana_game.prototype_config c
    join doksana_content.question_versions v on v.id = c.question_version_id where v.status = 'published';
  if not found then raise sqlstate 'PT503' using message = 'Deneme sorusu hazır değil.'; end if;
  insert into doksana_game.guests(session_hash) values (p_hash) on conflict (session_hash) do nothing;
  select id into guest_key from doksana_game.guests where session_hash = p_hash;
  -- İlk iki sekmenin tur oluşturması aynı misafir satırında sıraya girer.
  perform 1 from doksana_game.guests where id = guest_key for update;
  at_time := clock_timestamp();
  insert into doksana_game.rounds(guest_id, prototype_version_id, closes_at)
  values (guest_key, version_key, ((at_time at time zone 'Europe/Istanbul')::date + 1)::timestamp at time zone 'Europe/Istanbul')
  on conflict (guest_id, prototype_version_id) do nothing;
  select id into round_key from doksana_game.rounds where guest_id = guest_key and prototype_version_id = version_key;
  insert into doksana_game.round_questions(round_id, question_version_id) values (round_key, version_key)
    on conflict (round_id) do nothing;
  item := doksana_game.lock_owned(p_hash, round_key);
  at_time := clock_timestamp();
  item := doksana_game.expire_question(item, at_time);
  return doksana_game.snapshot(item, at_time);
end;
$$;

create function public.doksana_get_round(p_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz;
begin
  item := doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  item := doksana_game.expire_question(item, at_time);
  return doksana_game.snapshot(item, at_time);
end;
$$;

create function public.doksana_start_round(p_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz;
begin
  item := doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  item := doksana_game.expire_question(item, at_time);
  if item.status = 'ready' then
    update doksana_game.round_questions set status = 'active', started_at = at_time,
      deadline = least(at_time + interval '30 seconds', (select closes_at from doksana_game.rounds where id = p_round)),
      revision = revision + 1 where round_id = p_round returning * into item;
  end if;
  return doksana_game.snapshot(item, at_time);
end;
$$;

create function public.doksana_answer(p_hash text, p_round uuid, p_request uuid, p_input text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz; input_key text;
  previous doksana_game.submissions; outcome_value text; matches integer; is_ambiguous boolean;
  matched doksana_content.answers;
begin
  if p_request is null or p_input is null or length(p_input) not between 1 and 120 then
    raise sqlstate 'PT400' using message = 'Cevap ve istek kimliği gerekli.';
  end if;
  item := doksana_game.lock_owned(p_hash, p_round);
  -- Transaction başlangıcı veya istemcinin gönderdiği saat kabul ölçütü değildir.
  at_time := clock_timestamp();
  item := doksana_game.expire_question(item, at_time);
  input_key := doksana_content.normalize_answer(p_input);
  if length(input_key) not between 1 and 120 then raise sqlstate 'PT400' using message = 'Cevap boş olamaz.'; end if;
  select * into previous from doksana_game.submissions where round_id = p_round and request_id = p_request;
  if found then
    if previous.normalized_key <> input_key then raise sqlstate 'PT409' using message = 'İstek kimliği başka cevap için kullanılmış.'; end if;
    return jsonb_build_object('outcome', previous.outcome, 'duplicate', true, 'state', doksana_game.snapshot(item, at_time));
  end if;
  if item.status <> 'active' then
    return jsonb_build_object('outcome', case when item.status = 'expired' then 'expired' else 'finished' end,
      'duplicate', false, 'state', doksana_game.snapshot(item, at_time));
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
      where round_id = p_round returning * into item;
  else
    update doksana_game.round_questions set revision = revision + 1 where round_id = p_round returning * into item;
  end if;
  insert into doksana_game.submissions(round_id, request_id, normalized_key, outcome, received_at, expires_at)
  values (p_round, p_request, input_key, outcome_value, at_time, at_time + interval '30 days');
  return jsonb_build_object('outcome', outcome_value, 'duplicate', false, 'state', doksana_game.snapshot(item, at_time));
end;
$$;

create function public.doksana_finish_round(p_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz;
begin
  item := doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  item := doksana_game.expire_question(item, at_time);
  if item.status in ('ready', 'active') then raise sqlstate 'PT409' using message = 'Süre henüz dolmadı.'; end if;
  return doksana_game.snapshot(item, at_time);
end;
$$;

create function public.doksana_purge_submissions() returns bigint
language plpgsql security definer set search_path = '' as $$
declare removed bigint;
begin
  delete from doksana_game.submissions where expires_at <= clock_timestamp();
  get diagnostics removed = row_count;
  return removed;
end;
$$;

alter table doksana_game.guests enable row level security;
alter table doksana_game.prototype_config enable row level security;
alter table doksana_game.rounds enable row level security;
alter table doksana_game.round_questions enable row level security;
alter table doksana_game.submissions enable row level security;
revoke all on all tables in schema doksana_game from public;
revoke all on all functions in schema doksana_game from public;
revoke all on function public.doksana_open_round(text), public.doksana_get_round(text, uuid),
  public.doksana_start_round(text, uuid), public.doksana_answer(text, uuid, uuid, text),
  public.doksana_finish_round(text, uuid), public.doksana_purge_submissions() from public, anon, authenticated;
grant execute on function public.doksana_open_round(text), public.doksana_get_round(text, uuid),
  public.doksana_start_round(text, uuid), public.doksana_answer(text, uuid, uuid, text),
  public.doksana_finish_round(text, uuid), public.doksana_purge_submissions() to service_role;
commit;
