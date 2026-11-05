begin;
create table doksana_game.daily_publications (
  id uuid primary key default gen_random_uuid(),
  play_date date not null unique,
  revision integer not null default 1 check (revision > 0),
  scoring_version text not null check (length(scoring_version) between 1 and 80),
  is_demo boolean not null default false,
  status text not null default 'draft' check (status in ('draft', 'published')),
  published_at timestamptz,
  opens_at timestamptz generated always as (play_date::timestamp at time zone 'Europe/Istanbul') stored,
  closes_at timestamptz generated always as ((play_date + 1)::timestamp at time zone 'Europe/Istanbul') stored,
  check ((status = 'published') = (published_at is not null))
);
create table doksana_game.daily_questions (
  publication_id uuid not null references doksana_game.daily_publications(id) on delete cascade,
  position smallint not null check (position between 1 and 5),
  question_version_id uuid not null references doksana_content.question_versions(id) on delete restrict,
  primary key (publication_id, position),
  unique (publication_id, question_version_id)
);
create index on doksana_game.daily_questions(question_version_id);

create function doksana_game.guard_daily_publication() returns trigger
language plpgsql set search_path = '' as $$
begin
  if tg_op <> 'INSERT' and old.status = 'published' then
    raise exception 'Yayımlanmış günlük beşli değiştirilemez.';
  end if;
  if tg_op = 'DELETE' then return old; end if;
  if new.status = 'published' then
    if (select count(*) from doksana_game.daily_questions where publication_id = new.id) <> 5 then
      raise exception 'Günlük yayın tam beş soru içermeli.';
    end if;
    if exists (select 1 from doksana_game.daily_questions q
      join doksana_content.question_versions v on v.id = q.question_version_id
      where q.publication_id = new.id and v.status <> 'published') then
      raise exception 'Günlük yayının bütün soru sürümleri yayımlanmış olmalı.';
    end if;
    new.published_at := clock_timestamp();
  end if;
  return new;
end;
$$;
create trigger guard_daily_publication before insert or update or delete on doksana_game.daily_publications
for each row execute function doksana_game.guard_daily_publication();

create function doksana_game.guard_daily_question() returns trigger
language plpgsql set search_path = '' as $$
declare publication doksana_game.daily_publications;
begin
  -- Düzenleme ve yayın aynı üst satırda sıraya girer; yayınla yarışan alt kayıt donmuş kalır.
  for publication in select * from doksana_game.daily_publications
    where id in (case when tg_op <> 'INSERT' then old.publication_id end,
                 case when tg_op <> 'DELETE' then new.publication_id end)
    order by id for update loop
    if publication.status = 'published' then raise exception 'Yayımlanmış günlük beşli değiştirilemez.'; end if;
  end loop;
  if tg_op = 'DELETE' then return old; end if;
  return new;
end;
$$;
create trigger guard_daily_question before insert or update or delete on doksana_game.daily_questions
for each row execute function doksana_game.guard_daily_question();

alter table doksana_game.daily_publications enable row level security;
alter table doksana_game.daily_questions enable row level security;
revoke all on doksana_game.daily_publications, doksana_game.daily_questions from public, anon, authenticated, service_role;
revoke all on function doksana_game.guard_daily_publication(), doksana_game.guard_daily_question() from public;
commit;
