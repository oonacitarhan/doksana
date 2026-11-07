begin;
-- Kısa adlar tam kelimelerden türetilir; genel futbol terimleri kimlik sayılmaz.
create function doksana_content.informative_terms(p_key text) returns text[]
language sql immutable strict parallel safe set search_path='' as $$
  select coalesce(array_agg(word order by n),'{}'::text[]) from regexp_split_to_table(p_key,'[^a-z0-9]+') with ordinality t(word,n)
  where (word~'[a-z]' or length(word)>=4) and word<>all(array[
    'spor','sportif','faaliyet','faaliyetler','futbol','kulup','kulubu','takim','takimi','milli',
    'sk','fk','fc','cf','afc','as','a','s','ve','ile','the','of','club','football','sports','national','team']);
$$;
create function doksana_content.valid_short_forms(p_forms text[]) returns boolean
language sql immutable parallel safe set search_path='' as $$
  select p_forms is null or (coalesce(array_ndims(p_forms),1)=1 and cardinality(p_forms)<=20 and not exists(
    select 1 from unnest(p_forms) term where term is null or length(term) not between 1 and 120
      or cardinality(doksana_content.informative_terms(doksana_content.normalize_answer(term)))=0));
$$;
alter table doksana_content.answers add column short_forms text[] check(doksana_content.valid_short_forms(short_forms));
alter table doksana_game.submissions add column matcher_version text not null default 'exact-v1'
  check(matcher_version in ('exact-v1','tolerant-v2'));

create function doksana_content.default_short_forms(p_name text,p_kind text) returns setof text
language sql immutable strict parallel safe set search_path='' as $$
  with words as(select unnest(doksana_content.informative_terms(doksana_content.normalize_answer(p_name))) word
    where p_kind in ('futbolcu','kulüp','millî takım'))
  select word from words
  union select regexp_replace(word,'spor$','') from words where p_kind='kulüp' and word~'spor$' and length(word)>=7
  union select array_to_string(doksana_content.informative_terms(doksana_content.normalize_answer(p_name)),' ')
    where p_kind in ('futbolcu','kulüp','millî takım') and cardinality(doksana_content.informative_terms(doksana_content.normalize_answer(p_name)))>0;
$$;

-- Sınırı aşan uzaklık yalnız limit+1 döndürür. Bant en çok beş hücre genişliğindedir.
-- Komşu harf değişimi bir hatadır (Damerau–Levenshtein'in OSA biçimi).
create function doksana_content.bounded_distance(p_left text,p_right text,p_limit integer) returns integer
language plpgsql immutable strict parallel safe set search_path='' as $$
declare m integer:=length(p_left); n integer:=length(p_right); i integer; j integer; value integer; row_min integer;
  previous integer[]; before_previous integer[]; current_row integer[];
begin
  if p_limit not between 0 and 2 or m>200 or n>200 then raise invalid_parameter_value; end if;
  if p_left=p_right then return 0; end if;
  if abs(m-n)>p_limit then return p_limit+1; end if;
  if m=0 or n=0 then return least(greatest(m,n),p_limit+1); end if;
  previous:=array_fill(p_limit+1,array[n+1],array[0]);
  for j in 0..least(n,p_limit) loop previous[j]:=j; end loop;
  before_previous:=previous;
  for i in 1..m loop
    current_row:=array_fill(p_limit+1,array[n+1],array[0]);current_row[0]:=least(i,p_limit+1);row_min:=current_row[0];
    for j in greatest(1,i-p_limit)..least(n,i+p_limit) loop
      value:=least(previous[j]+1,current_row[j-1]+1,previous[j-1]+case when substr(p_left,i,1)=substr(p_right,j,1)then 0 else 1 end);
      if i>1 and j>1 and substr(p_left,i,1)=substr(p_right,j-1,1) and substr(p_left,i-1,1)=substr(p_right,j,1) then
        value:=least(value,before_previous[j-2]+1);
      end if;
      current_row[j]:=least(value,p_limit+1);row_min:=least(row_min,current_row[j]);
    end loop;
    if row_min>p_limit then return p_limit+1; end if;
    before_previous:=previous;previous:=current_row;
  end loop;
  return least(previous[n],p_limit+1);
end;
$$;
create function doksana_content.answer_match_keys(p_id uuid) returns table(answer_id uuid,key text,key_kind text)
language sql stable set search_path='' as $$
  select a.id,doksana_content.normalize_answer(a.display_name),'alias' from doksana_content.answers a where a.question_version_id=p_id and a.points is not null
  union select s.answer_id,s.normalized_key,'alias' from doksana_content.answer_spellings s join doksana_content.answers a on a.id=s.answer_id
    where s.question_version_id=p_id and (s.approved or s.ambiguous) and a.points is not null
  union select a.id,doksana_content.normalize_answer(f.term),'short' from doksana_content.answers a
    join doksana_content.entities e on e.id=a.entity_id
    cross join lateral (
      select unnest(a.short_forms) term where a.short_forms is not null
      union select * from doksana_content.default_short_forms(a.display_name,e.kind) where a.short_forms is null
    ) f where a.question_version_id=p_id and a.points is not null and length(f.term)>0;
$$;
create function doksana_content.match_answers(p_id uuid,p_input text)
returns table(answer_id uuid,match_kind text,distance integer,rank integer)
language plpgsql stable set search_path='' as $$
declare input_key text:=doksana_content.normalize_answer(p_input); raw_key text;
begin
  if input_key is null or length(input_key) not between 1 and 120 then return; end if;
  -- Tam görünen ad her zaman kısmi/yakın yazımdan önce gelir.
  return query select a.id,'exact'::text,0,(row_number()over(order by a.points desc,a.id))::integer
    from doksana_content.answers a where a.question_version_id=p_id and a.points is not null
      and doksana_content.normalize_answer(a.display_name)=input_key;
  if found then return; end if;
  if cardinality(doksana_content.informative_terms(input_key))=0 then return; end if;
  raw_key:=input_key;
  input_key:=array_to_string(doksana_content.informative_terms(input_key),' ');
  return query with exact_keys as(
    select k.answer_id,min(k.key_kind) as kind from doksana_content.answer_match_keys(p_id)k where k.key in(input_key,raw_key) group by k.answer_id
  ) select a.id,k.kind,0,(row_number()over(order by a.points desc,doksana_content.normalize_answer(a.display_name)collate "C",a.id))::integer
    from exact_keys k join doksana_content.answers a on a.id=k.answer_id;
  if found or length(replace(raw_key,' ',''))<4 or input_key!~'[a-z]' then return; end if;
  return query with candidates as materialized(
    select k.answer_id,k.key,inputs.v as input,case when least(length(replace(k.key,' ','')),inputs.size)<=7 then 1 else 2 end as threshold
    from doksana_content.answer_match_keys(p_id)k join doksana_content.answers a on a.id=k.answer_id
    join doksana_content.entities e on e.id=a.entity_id
    cross join (select distinct v,length(replace(v,' ','')) as size from unnest(array[raw_key,input_key])v)inputs
    where e.kind in ('futbolcu','kulüp','millî takım') and length(k.key) between 4 and 122 and length(replace(k.key,' ',''))>=4 and inputs.size>=4
      and abs(length(k.key)-length(inputs.v))<=case when least(length(replace(k.key,' ','')),inputs.size)<=7 then 1 else 2 end
      and cardinality(doksana_content.informative_terms(k.key))>0
      and regexp_replace(k.key,'[^0-9]','','g')=regexp_replace(inputs.v,'[^0-9]','','g')
  ), measured as materialized(
    select k.answer_id,k.threshold,doksana_content.bounded_distance(k.input,k.key,k.threshold) as delta from candidates k
  ), accepted as(
    select k.answer_id,min(k.delta) as delta from measured k where k.delta<=k.threshold group by k.answer_id
  ) select a.id,'fuzzy'::text,k.delta,(row_number()over(order by a.points desc,k.delta,doksana_content.normalize_answer(a.display_name)collate "C",a.id))::integer
    from accepted k join doksana_content.answers a on a.id=k.answer_id;
end;
$$;

-- Mevcut editör işlemleri/UUID makbuzları korunur; yalnız yeni kısa ad alanı eklenir.
alter function doksana_admin.save_version(uuid,jsonb) rename to save_version_before_matching;
create function doksana_admin.save_version(p_id uuid,doc jsonb) returns void
language plpgsql set search_path='' as $$
declare item jsonb; forms text[];
begin
  for item in select * from jsonb_array_elements(doc->'answers') loop
    if item?'short_forms' and item->'short_forms'<>'null'::jsonb then
      if jsonb_typeof(item->'short_forms')<>'array' or jsonb_array_length(item->'short_forms')>20
        or exists(select 1 from jsonb_array_elements(item->'short_forms')v where jsonb_typeof(v)<>'string')then raise invalid_parameter_value;end if;
    end if;
  end loop;
  perform doksana_admin.save_version_before_matching(p_id,doc);
  for item in select * from jsonb_array_elements(doc->'answers') loop
    -- Eski istemci bu alanı göndermiyorsa kayıtlı elle tanımlar kaybolmaz.
    if item?'short_forms' then
      forms:=case when item->'short_forms'='null'::jsonb then null else array(select jsonb_array_elements_text(item->'short_forms')) end;
      update doksana_content.answers set short_forms=forms where id=(item->>'id')::uuid and question_version_id=p_id;
    end if;
  end loop;
end;
$$;
alter function doksana_admin.clone_version(uuid) rename to clone_version_before_matching;
create function doksana_admin.clone_version(p_source uuid) returns uuid
language plpgsql set search_path='' as $$
declare new_id uuid;
begin
  new_id:=doksana_admin.clone_version_before_matching(p_source);
  update doksana_content.answers n set short_forms=a.short_forms from doksana_content.answers a
    where a.question_version_id=p_source and n.question_version_id=new_id and n.entity_id=a.entity_id;
  return new_id;
end;
$$;
alter function doksana_admin.version_detail(uuid) rename to version_detail_before_matching;
create function doksana_admin.version_detail(p_id uuid) returns jsonb
language sql stable set search_path='' as $$
  with original as materialized(select doksana_admin.version_detail_before_matching(p_id) as value)
  select jsonb_set(original.value,'{answers}',coalesce((
    select jsonb_agg(v||jsonb_build_object('short_forms',a.short_forms)order by n)
    from jsonb_array_elements(original.value->'answers') with ordinality t(v,n)
    join doksana_content.answers a on a.id=(v->>'id')::uuid),'[]'::jsonb)) from original;
$$;
-- Eski Worker'ın katı sözleşmesi migration'dan sonra da çalışır. Yeni ayrıntı ayrı RPC'dedir.
alter function public.doksana_admin_read(text,text,uuid,text) set schema doksana_admin;
alter function doksana_admin.doksana_admin_read(text,text,uuid,text) rename to read_before_matching;
create function public.doksana_admin_read(p_hash text,p_view text,p_id uuid,p_cursor text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
  result:=doksana_admin.read_before_matching(p_hash,p_view,p_id,p_cursor);
  if p_view='detail' then result:=jsonb_set(result,'{answers}',coalesce((select jsonb_agg(v-'short_forms' order by n)
    from jsonb_array_elements(result->'answers')with ordinality t(v,n)),'[]'::jsonb));end if;
  return result;
end;
$$;
create function public.doksana_admin_matching_detail(p_hash text,p_id uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
begin
  perform doksana_admin.require_admin(p_hash);
  if not exists(select 1 from doksana_content.question_versions where id=p_id)then raise insufficient_privilege;end if;
  return doksana_admin.version_detail(p_id);
end;
$$;

create or replace function public.doksana_answer(p_hash text, p_round uuid, p_position integer, p_request uuid, p_input text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_game.round_questions; at_time timestamptz; input_key text;
  previous doksana_game.submissions; outcome_value text;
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
  select a.* into matched from doksana_content.match_answers(item.question_version_id,p_input)m
    join doksana_content.answers a on a.id=m.answer_id where m.rank=1;
  outcome_value:=case when found then 'goal' else 'wrong' end;
  if outcome_value = 'goal' then
    update doksana_game.round_questions set status = 'goal', accepted_answer_id = matched.id,
      points = matched.points, finalized_at = at_time, revision = revision + 1
      where round_id = p_round and position = p_position;
  else
    update doksana_game.round_questions set revision = revision + 1 where round_id = p_round and position = p_position;
  end if;
  insert into doksana_game.submissions(round_id, position, request_id, normalized_key, outcome, received_at, expires_at, matcher_version)
    values (p_round, p_position, p_request, input_key, outcome_value, at_time, at_time + interval '30 days', 'tolerant-v2');
  update doksana_game.rounds set revision = revision + 1 where id = p_round;
  perform doksana_game.reconcile_round(p_round, at_time);
  return jsonb_build_object('outcome', outcome_value, 'duplicate', false, 'state', doksana_game.snapshot(p_round, at_time));
end;
$$;

create or replace function public.doksana_admin_preview(p_hash text,p_id uuid,p_text text) returns jsonb
language plpgsql security definer set search_path='' as $$
begin
  perform doksana_admin.require_admin(p_hash);
  if p_text is null or length(p_text) not between 1 and 120 then raise invalid_parameter_value;end if;
  if not exists(select 1 from doksana_content.question_versions where id=p_id)then raise insufficient_privilege;end if;
  return (with matched as materialized(select * from doksana_content.match_answers(p_id,p_text))
    select jsonb_build_object('normalized',doksana_content.normalize_answer(p_text),'matcher_version','tolerant-v2',
      'outcome',case when exists(select 1 from matched)then 'goal' else 'wrong' end,
      'matches',coalesce((select jsonb_agg(jsonb_build_object('answer',a.display_name,'points',a.points,'side',a.goal_side,
        'selected',m.rank=1,'match_kind',m.match_kind,'distance',m.distance)order by m.rank)
        from matched m join doksana_content.answers a on a.id=m.answer_id),'[]'::jsonb)));
end;
$$;
revoke all on function doksana_content.informative_terms(text),doksana_content.valid_short_forms(text[]),
  doksana_content.default_short_forms(text,text),doksana_content.bounded_distance(text,text,integer),
  doksana_content.answer_match_keys(uuid),doksana_content.match_answers(uuid,text)
  from public,anon,authenticated,service_role;
revoke all on function doksana_admin.save_version(uuid,jsonb),doksana_admin.clone_version(uuid),doksana_admin.version_detail(uuid),
  doksana_admin.save_version_before_matching(uuid,jsonb),doksana_admin.clone_version_before_matching(uuid),
  doksana_admin.version_detail_before_matching(uuid),doksana_admin.read_before_matching(text,text,uuid,text)
  from public,anon,authenticated,service_role;
revoke all on function public.doksana_admin_matching_detail(text,uuid),public.doksana_admin_read(text,text,uuid,text),
  public.doksana_admin_preview(text,uuid,text),public.doksana_answer(text,uuid,integer,uuid,text) from public,anon,authenticated;
grant execute on function public.doksana_admin_matching_detail(text,uuid),public.doksana_admin_read(text,text,uuid,text),
  public.doksana_admin_preview(text,uuid,text),public.doksana_answer(text,uuid,integer,uuid,text) to service_role;
notify pgrst,'reload schema';
commit;
