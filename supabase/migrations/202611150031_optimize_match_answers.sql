begin;

-- Tam görünen ad aramalarında tablo taramasını ve satır başına normalleştirmeyi kaldırır.
alter table doksana_content.answers
  add column normalized_display_name text
  generated always as (doksana_content.normalize_answer(display_name)) stored;

create index answers_question_version_normalized_display_name_idx
  on doksana_content.answers(question_version_id, normalized_display_name)
  where points is not null;

-- Anlamlı terimler cevap başına tek kez hesaplanır.
create or replace function doksana_content.default_short_forms(p_name text, p_kind text) returns setof text
language sql immutable strict parallel safe set search_path = '' as $$
  with base as materialized (
    select doksana_content.informative_terms(doksana_content.normalize_answer(p_name)) as terms
    where p_kind in ('futbolcu', 'kulüp', 'millî takım')
  ), words as (
    select unnest(terms) as word from base
  )
  select word from words
  union
  select regexp_replace(word, 'spor$', '') from words
    where p_kind = 'kulüp' and word ~ 'spor$' and length(word) >= 7
  union
  select array_to_string(terms, ' ') from base
    where cardinality(terms) > 0;
$$;

-- Üç bant satırı döngü dışında bir kez ayrılır; her adımda yalnız sınır hücreleri sıfırlanır.
create or replace function doksana_content.bounded_distance(p_left text, p_right text, p_limit integer) returns integer
language plpgsql immutable strict parallel safe set search_path = '' as $$
declare
  m integer := length(p_left);
  n integer := length(p_right);
  inf integer := p_limit + 1;
  i integer;
  j integer;
  lo integer;
  hi integer;
  value integer;
  row_min integer;
  left_char text;
  prev_left_char text := '';
  right_char text;
  previous integer[];
  before_previous integer[];
  current_row integer[];
  recycle integer[];
begin
  if p_limit not between 0 and 2 or m > 200 or n > 200 then raise invalid_parameter_value; end if;
  if p_left = p_right then return 0; end if;
  if abs(m - n) > p_limit then return inf; end if;
  if m = 0 or n = 0 then return least(greatest(m, n), inf); end if;
  previous := array_fill(inf, array[n + 1], array[0]);
  before_previous := array_fill(inf, array[n + 1], array[0]);
  current_row := array_fill(inf, array[n + 1], array[0]);
  for j in 0..least(n, p_limit) loop
    previous[j] := j;
  end loop;
  for i in 1..m loop
    left_char := substr(p_left, i, 1);
    lo := greatest(1, i - p_limit);
    hi := least(n, i + p_limit);
    current_row[0] := least(i, inf);
    if lo > 1 then current_row[lo - 1] := inf; end if;
    if hi < n then current_row[hi + 1] := inf; end if;
    row_min := current_row[0];
    for j in lo..hi loop
      right_char := substr(p_right, j, 1);
      value := least(
        previous[j] + 1,
        current_row[j - 1] + 1,
        previous[j - 1] + case when left_char = right_char then 0 else 1 end
      );
      if i > 1 and j > 1 and left_char = substr(p_right, j - 1, 1) and prev_left_char = right_char then
        value := least(value, before_previous[j - 2] + 1);
      end if;
      current_row[j] := least(value, inf);
      row_min := least(row_min, current_row[j]);
    end loop;
    if row_min > p_limit then return inf; end if;
    recycle := before_previous;
    before_previous := previous;
    previous := current_row;
    current_row := recycle;
    prev_left_char := left_char;
  end loop;
  return least(previous[n], inf);
end;
$$;

create or replace function doksana_content.answer_match_keys(p_id uuid) returns table(answer_id uuid, key text, key_kind text)
language sql stable set search_path = '' as $$
  select a.id, a.normalized_display_name, 'alias'
    from doksana_content.answers a
    where a.question_version_id = p_id and a.points is not null
  union
  select s.answer_id, s.normalized_key, 'alias'
    from doksana_content.answer_spellings s
    join doksana_content.answers a on a.id = s.answer_id
    where s.question_version_id = p_id and (s.approved or s.ambiguous) and a.points is not null
  union
  select a.id, f.key, 'short'
    from doksana_content.answers a
    join doksana_content.entities e on e.id = a.entity_id
    cross join lateral (
      select doksana_content.normalize_answer(term) as key
        from unnest(a.short_forms) as term
        where a.short_forms is not null and length(term) > 0
      union
      select term as key
        from doksana_content.default_short_forms(a.normalized_display_name, e.kind) as term
        where a.short_forms is null and length(term) > 0
    ) f
    where a.question_version_id = p_id and a.points is not null;
$$;

create or replace function doksana_content.match_answers(p_id uuid, p_input text)
returns table(answer_id uuid, match_kind text, distance integer, rank integer)
language plpgsql stable set search_path = '' as $$
declare
  input_key text := doksana_content.normalize_answer(p_input);
  input_terms text[];
  raw_key text;
  can_fuzzy boolean;
begin
  if input_key is null or length(input_key) not between 1 and 120 then return; end if;
  -- Tam görünen ad her zaman kısmi/yakın yazımdan önce gelir.
  return query
    select a.id, 'exact'::text, 0, (row_number() over (order by a.points desc, a.id))::integer
    from doksana_content.answers a
    where a.question_version_id = p_id
      and a.points is not null
      and a.normalized_display_name = input_key;
  if found then return; end if;

  input_terms := doksana_content.informative_terms(input_key);
  if cardinality(input_terms) = 0 then return; end if;
  raw_key := input_key;
  input_key := array_to_string(input_terms, ' ');
  can_fuzzy := length(replace(raw_key, ' ', '')) >= 4 and input_key ~ '[a-z]';

  -- Alias/kısa ad kesin eşleşmesi ile bulanık arama aynı anahtar kümesini tek kez üretir.
  return query
  with match_keys as materialized (
    select k.answer_id, k.key, k.key_kind
    from doksana_content.answer_match_keys(p_id) k
  ), exact_keys as materialized (
    select k.answer_id, min(k.key_kind) as kind
    from match_keys k
    where k.key in (input_key, raw_key)
    group by k.answer_id
  ), inputs as materialized (
    select u.v, length(replace(u.v, ' ', '')) as size, regexp_replace(u.v, '[^0-9]', '', 'g') as digits
    from (select distinct v from unnest(array[raw_key, input_key]) v) u
    where can_fuzzy
      and not exists (select 1 from exact_keys)
      and length(replace(u.v, ' ', '')) >= 4
  ), prefiltered as materialized (
    select k.answer_id, k.key, inputs.v as input,
      case when least(ks.key_size, inputs.size) <= 7 then 1 else 2 end as threshold
    from inputs
    join match_keys k
      on length(k.key) between 4 and 122
      and abs(length(k.key) - length(inputs.v)) <= 2
    cross join lateral (select length(replace(k.key, ' ', '')) as key_size) ks
    join doksana_content.answers a on a.id = k.answer_id
    join doksana_content.entities e on e.id = a.entity_id
    where e.kind in ('futbolcu', 'kulüp', 'millî takım')
      and ks.key_size >= 4
      and abs(length(k.key) - length(inputs.v)) <= case when least(ks.key_size, inputs.size) <= 7 then 1 else 2 end
      and regexp_replace(k.key, '[^0-9]', '', 'g') = inputs.digits
  ), candidates as materialized (
    select k.answer_id, k.key, k.input, k.threshold
    from prefiltered k
    where cardinality(doksana_content.informative_terms(k.key)) > 0
  ), measured as materialized (
    select k.answer_id, k.threshold, doksana_content.bounded_distance(k.input, k.key, k.threshold) as delta
    from candidates k
  ), accepted as (
    select k.answer_id, min(k.delta) as delta
    from measured k
    where k.delta <= k.threshold
    group by k.answer_id
  )
  select a.id, k.kind, 0,
    (row_number() over (order by a.points desc, a.normalized_display_name collate "C", a.id))::integer
  from exact_keys k
  join doksana_content.answers a on a.id = k.answer_id
  union all
  select a.id, 'fuzzy'::text, k.delta,
    (row_number() over (order by a.points desc, k.delta, a.normalized_display_name collate "C", a.id))::integer
  from accepted k
  join doksana_content.answers a on a.id = k.answer_id;
end;
$$;

revoke all on function
  doksana_content.default_short_forms(text, text),
  doksana_content.bounded_distance(text, text, integer),
  doksana_content.answer_match_keys(uuid),
  doksana_content.match_answers(uuid, text)
  from public, anon, authenticated, service_role;

commit;
