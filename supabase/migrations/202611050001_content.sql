begin;

-- Cevap anahtarı Data API'nin public şemasında tutulmaz.
create schema doksana_content;
revoke all on schema doksana_content from public;

-- Hem içerik önizlemesi hem ilerideki oyun RPC'si bu tek kurala başvurur.
create function doksana_content.normalize_answer(value text) returns text
language sql immutable strict parallel safe set search_path = '' as $$
  select btrim(regexp_replace(
    regexp_replace(
      lower(translate(regexp_replace(normalize(value, NFKD), U&'[\0300-\036f]', '', 'g'), 'ı', 'i') collate "C"),
      '[''’.]', '', 'g'),
    '[[:space:]‐‑–—-]+', ' ', 'g'));
$$;

create table doksana_content.research_imports (
  digest text primary key check (digest ~ '^[a-f0-9]{64}$'),
  file_name text not null,
  researched_on date not null,
  imported_at timestamptz not null default now()
);

create table doksana_content.entities (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('futbolcu', 'kulüp', 'millî takım', 'turnuva yılı')),
  canonical_name text not null check (btrim(canonical_name) <> ''),
  unique (kind, canonical_name)
);

create table doksana_content.questions (
  key text primary key check (btrim(key) <> ''),
  topic text not null,
  pool_group text not null
);

create table doksana_content.question_versions (
  id uuid primary key default gen_random_uuid(),
  question_key text not null references doksana_content.questions(key) on delete restrict,
  revision integer not null check (revision > 0),
  prompt text not null check (btrim(prompt) <> ''),
  scope_note text not null check (btrim(scope_note) <> ''),
  editor_note text not null default '',
  import_digest text references doksana_content.research_imports(digest) on delete restrict,
  status text not null default 'draft' check (status in ('draft', 'published')),
  scope_reviewed boolean not null default false,
  answers_reviewed boolean not null default false,
  aliases_reviewed boolean not null default false,
  evidence_reviewed boolean not null default false,
  published_at timestamptz,
  created_at timestamptz not null default now(),
  unique (question_key, revision),
  unique (question_key, import_digest),
  check ((status = 'published') = (published_at is not null))
);
create index on doksana_content.question_versions(import_digest);

create table doksana_content.answers (
  id uuid primary key default gen_random_uuid(),
  question_version_id uuid not null references doksana_content.question_versions(id) on delete restrict,
  entity_id uuid not null references doksana_content.entities(id) on delete restrict,
  -- Yayımlanan sürümde görünen ad, değişebilen varlık kaydından bağımsızdır.
  display_name text not null check (btrim(display_name) <> ''),
  rarity_tier smallint check (rarity_tier between 1 and 5),
  points smallint generated always as (rarity_tier * 20) stored,
  rarity_rationale text,
  rarity_confidence text check (rarity_confidence in ('low', 'medium', 'high')),
  goal_side text check (goal_side in ('left', 'right')),
  measured_popularity jsonb,
  unique (question_version_id, entity_id),
  unique (id, question_version_id)
);
create index on doksana_content.answers(entity_id);

create table doksana_content.answer_spellings (
  question_version_id uuid not null,
  answer_id uuid not null,
  spelling text not null check (btrim(spelling) <> ''),
  normalized_key text generated always as (doksana_content.normalize_answer(spelling)) stored,
  kind text not null check (kind in ('canonical', 'ascii', 'alias')),
  approved boolean not null default false,
  primary key (answer_id, spelling),
  foreign key (answer_id, question_version_id)
    references doksana_content.answers(id, question_version_id) on delete restrict,
  check (normalized_key <> '')
);
create index on doksana_content.answer_spellings(question_version_id, normalized_key);

create table doksana_content.evidence (
  id uuid primary key default gen_random_uuid(),
  question_version_id uuid not null references doksana_content.question_versions(id) on delete restrict,
  source_key text not null,
  title text not null check (btrim(title) <> ''),
  url text not null check (url ~ '^https://[^[:space:]]+$'),
  source_kind text not null,
  checked_on date not null,
  review_note text not null,
  unique (question_version_id, source_key),
  unique (id, question_version_id)
);

-- Ortak soru kaynağının her cevabı ayrı ayrı kanıtladığı varsayılmaz.
create table doksana_content.answer_evidence (
  question_version_id uuid not null,
  answer_id uuid not null,
  evidence_id uuid not null,
  primary key (answer_id, evidence_id),
  foreign key (answer_id, question_version_id)
    references doksana_content.answers(id, question_version_id) on delete restrict,
  foreign key (evidence_id, question_version_id)
    references doksana_content.evidence(id, question_version_id) on delete restrict
);
create index on doksana_content.answer_evidence(evidence_id, question_version_id);
create index on doksana_content.answer_evidence(question_version_id);

create function doksana_content.publication_issues(version_id uuid) returns text[]
language sql stable set search_path = '' as $$
  select array(
    select issue from (
      select 'Soru sürümü bulunamadı.' as issue where not exists (
        select from doksana_content.question_versions where id = version_id)
      union all
      select 'Kapsam, tam cevap kümesi, alias ve kaynak incelemesi tamamlanmalı.'
      where exists (select from doksana_content.question_versions where id = version_id
        and not (scope_reviewed and answers_reviewed and aliases_reviewed and evidence_reviewed))
      union all
      select 'En az bir cevap ve bir 100 puanlık cevap gerekli.' where not exists (
        select from doksana_content.answers where question_version_id = version_id and points = 100)
      union all
      select 'Her cevapta kademe, nadirlik gerekçesi/güveni ve sabit sağ/sol yön gerekli.' where exists (
        select from doksana_content.answers where question_version_id = version_id
        and (rarity_tier is null or nullif(btrim(rarity_rationale), '') is null
          or rarity_confidence is null or goal_side is null))
      union all
      select 'Her cevap en az bir kaynakla ilişkilendirilmeli.' where exists (
        select from doksana_content.answers a where a.question_version_id = version_id and not exists (
          select from doksana_content.answer_evidence e where e.answer_id = a.id))
      union all
      select 'Her cevabın kanonik yazımı onaylanmalı; tüm ek yazımlar incelenmeli.' where exists (
        select from doksana_content.answers a where a.question_version_id = version_id and not exists (
          select from doksana_content.answer_spellings s where s.answer_id = a.id and s.approved
            and s.kind = 'canonical' and s.spelling = a.display_name))
        or exists (select from doksana_content.answer_spellings where question_version_id = version_id and not approved)
      union all
      select 'Soru içinde farklı cevaplara giden normalize yazım çakışması var.' where exists (
        select normalized_key from doksana_content.answer_spellings where question_version_id = version_id
        group by normalized_key having count(distinct answer_id) > 1)
    ) checks order by issue
  );
$$;

create function doksana_content.guard_version() returns trigger
language plpgsql set search_path = '' as $$
declare issues text[];
begin
  if tg_op <> 'INSERT' and old.status = 'published' then
    raise exception 'Yayımlanmış soru sürümü değiştirilemez; yeni revizyon oluşturun.';
  end if;
  if tg_op = 'DELETE' then return old; end if;
  if new.status = 'published' then
    -- Kontrol bayraklarının aynı UPDATE içinde gizlice atlanmasını engeller.
    if tg_op = 'INSERT' or not (new.scope_reviewed and new.answers_reviewed
      and new.aliases_reviewed and new.evidence_reviewed) then
      raise exception 'Yayın koşulları tamamlanmadı.';
    end if;
    issues := doksana_content.publication_issues(new.id);
    if cardinality(issues) > 0 then
      raise exception 'Yayın koşulları tamamlanmadı: %', array_to_string(issues, ' ');
    end if;
    new.published_at := clock_timestamp();
  end if;
  return new;
end;
$$;
create trigger guard_version before insert or update or delete on doksana_content.question_versions
for each row execute function doksana_content.guard_version();

create function doksana_content.guard_version_child() returns trigger
language plpgsql set search_path = '' as $$
declare parent_id uuid; parent_status text;
begin
  if tg_op = 'UPDATE' and old.question_version_id <> new.question_version_id then
    raise exception 'Kayıt başka soru sürümüne taşınamaz.';
  end if;
  if tg_op = 'DELETE' then parent_id := old.question_version_id;
  else parent_id := new.question_version_id; end if;
  -- Yayınla eşzamanlı cevap/alias/kanıt yazımı aynı ebeveyn kilidine girer.
  select status into parent_status from doksana_content.question_versions where id = parent_id for update;
  if parent_status = 'published' then
    raise exception 'Yayımlanmış soru sürümünün cevap, alias veya kanıtı değiştirilemez.';
  end if;
  if tg_op = 'DELETE' then return old; else return new; end if;
end;
$$;

create trigger guard_answers before insert or update or delete on doksana_content.answers
for each row execute function doksana_content.guard_version_child();
create trigger guard_spellings before insert or update or delete on doksana_content.answer_spellings
for each row execute function doksana_content.guard_version_child();
create trigger guard_evidence before insert or update or delete on doksana_content.evidence
for each row execute function doksana_content.guard_version_child();
create trigger guard_answer_evidence before insert or update or delete on doksana_content.answer_evidence
for each row execute function doksana_content.guard_version_child();

alter table doksana_content.research_imports enable row level security;
alter table doksana_content.entities enable row level security;
alter table doksana_content.questions enable row level security;
alter table doksana_content.question_versions enable row level security;
alter table doksana_content.answers enable row level security;
alter table doksana_content.answer_spellings enable row level security;
alter table doksana_content.evidence enable row level security;
alter table doksana_content.answer_evidence enable row level security;
revoke all on all tables in schema doksana_content from public;
revoke all on all functions in schema doksana_content from public;
alter default privileges in schema doksana_content revoke all on tables from public;
alter default privileges in schema doksana_content revoke execute on functions from public;
commit;
