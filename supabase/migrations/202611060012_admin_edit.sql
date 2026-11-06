begin;
create index on doksana_admin.audit(actor);
-- Kalıcı makbuz içerik komutunun tekrarında ikinci sürüm üretilmesini önler.
-- Ayrıntılı 14 günlük operasyon günlüğünden ayrı; ham istek/kimlik bilgisi tutmaz.
create table doksana_admin.receipts (
  actor uuid not null references doksana_auth.accounts(player_id) on delete cascade,
  request_id uuid not null,
  digest text not null,
  result jsonb not null,
  primary key(actor,request_id)
);
alter table doksana_admin.receipts enable row level security;
revoke all on doksana_admin.receipts from public,anon,authenticated,service_role;
create function doksana_admin.clone_version(p_source uuid) returns uuid
language plpgsql set search_path='' as $$
declare source doksana_content.question_versions; new_id uuid;
begin
  -- Kalıcı soru kilidi, iki yöneticinin aynı revizyon numarasını seçmesini önler.
  perform 1 from doksana_content.questions where key=(select question_key from doksana_content.question_versions where id=p_source) for update;
  select * into source from doksana_content.question_versions where id=p_source for update;
  if not found then raise insufficient_privilege; end if;
  insert into doksana_content.question_versions(question_key,revision,prompt,scope_note,editor_note)
    select source.question_key,max(revision)+1,source.prompt,source.scope_note,source.editor_note
    from doksana_content.question_versions where question_key=source.question_key returning id into new_id;
  insert into doksana_content.answers(question_version_id,entity_id,display_name,rarity_tier,rarity_rationale,rarity_confidence,goal_side,measured_popularity)
    select new_id,entity_id,display_name,rarity_tier,rarity_rationale,rarity_confidence,goal_side,measured_popularity from doksana_content.answers where question_version_id=p_source;
  insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind,approved,ambiguous)
    select new_id,n.id,s.spelling,s.kind,s.approved,s.ambiguous from doksana_content.answer_spellings s
    join doksana_content.answers a on a.id=s.answer_id join doksana_content.answers n on n.entity_id=a.entity_id and n.question_version_id=new_id where s.question_version_id=p_source;
  insert into doksana_content.evidence(question_version_id,source_key,title,url,source_kind,checked_on,review_note)
    select new_id,source_key,title,url,source_kind,checked_on,review_note from doksana_content.evidence where question_version_id=p_source;
  insert into doksana_content.answer_evidence(question_version_id,answer_id,evidence_id)
    select new_id,n.id,ne.id from doksana_content.answer_evidence ae join doksana_content.answers a on a.id=ae.answer_id
    join doksana_content.answers n on n.entity_id=a.entity_id and n.question_version_id=new_id
    join doksana_content.evidence e on e.id=ae.evidence_id join doksana_content.evidence ne on ne.source_key=e.source_key and ne.question_version_id=new_id where ae.question_version_id=p_source;
  return new_id;
end;
$$;
create function doksana_admin.save_version(p_id uuid,doc jsonb) returns void
language plpgsql set search_path='' as $$
declare answer jsonb; source jsonb; spelling jsonb; entity uuid; source_id uuid; answer_id uuid;
begin
  if jsonb_typeof(doc->'answers') is distinct from 'array' or jsonb_typeof(doc->'sources') is distinct from 'array'
    or jsonb_array_length(doc->'answers')>100 or jsonb_array_length(doc->'sources')>50
    or length(doc->>'prompt') not between 1 and 2000 or length(doc->>'scope_note') not between 1 and 4000
    or length(doc->>'editor_note')>4000 then raise invalid_parameter_value; end if;
  update doksana_content.question_versions set prompt=doc->>'prompt',scope_note=doc->>'scope_note',editor_note=doc->>'editor_note',
    scope_reviewed=(doc->'checks'->>'scope')::boolean,answers_reviewed=(doc->'checks'->>'answers')::boolean,
    aliases_reviewed=(doc->'checks'->>'aliases')::boolean,evidence_reviewed=(doc->'checks'->>'evidence')::boolean,
    editor_revision=editor_revision+1 where id=p_id;
  -- Sürüm kilitlidir; bağlı nesneler tek işlemde değiştirilir, ara hâl okunmaz.
  delete from doksana_content.answer_evidence where question_version_id=p_id;
  delete from doksana_content.answer_spellings where question_version_id=p_id;
  delete from doksana_content.answers where question_version_id=p_id and id not in(select (v->>'id')::uuid from jsonb_array_elements(doc->'answers')v);
  delete from doksana_content.evidence where question_version_id=p_id;
  for source in select * from jsonb_array_elements(doc->'sources') loop
    if length(source->>'key') not between 1 and 80 or length(source->>'title') not between 1 and 300
      or length(source->>'url')>2000 or length(source->>'kind') not between 1 and 120 or length(source->>'note')>4000 then raise invalid_parameter_value; end if;
    insert into doksana_content.evidence(question_version_id,source_key,title,url,source_kind,checked_on,review_note)
      values(p_id,source->>'key',source->>'title',source->>'url',source->>'kind',(source->>'checked_on')::date,source->>'note');
  end loop;
  for answer in select * from jsonb_array_elements(doc->'answers') loop
    if jsonb_typeof(answer->'spellings') is distinct from 'array' or jsonb_typeof(answer->'sources') is distinct from 'array'
      or jsonb_array_length(answer->'spellings')>20 or jsonb_array_length(answer->'sources')>50
      or length(answer->>'entity_name') not between 1 and 200 or length(answer->>'display_name') not between 1 and 200
      or length(answer->>'rationale')>2000 then raise invalid_parameter_value; end if;
    answer_id:=(answer->>'id')::uuid;
    if exists(select 1 from doksana_content.answers where id=answer_id and question_version_id<>p_id) then raise invalid_parameter_value; end if;
    insert into doksana_content.entities(kind,canonical_name)values(answer->>'kind',answer->>'entity_name')on conflict(kind,canonical_name)do nothing;
    select id into entity from doksana_content.entities where kind=answer->>'kind' and canonical_name=answer->>'entity_name';
    insert into doksana_content.answers as a(id,question_version_id,entity_id,display_name,rarity_tier,rarity_rationale,rarity_confidence,goal_side)
      values(answer_id,p_id,entity,answer->>'display_name',(answer->>'tier')::smallint,answer->>'rationale',answer->>'confidence',answer->>'side')
      on conflict(id)do update set entity_id=excluded.entity_id,display_name=excluded.display_name,rarity_tier=excluded.rarity_tier,
        rarity_rationale=excluded.rarity_rationale,rarity_confidence=excluded.rarity_confidence,goal_side=excluded.goal_side,
        measured_popularity=case when a.entity_id=excluded.entity_id then a.measured_popularity end;
    for spelling in select * from jsonb_array_elements(answer->'spellings') loop
      if length(spelling->>'spelling') not between 1 and 200 then raise invalid_parameter_value; end if;
      insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind,approved,ambiguous)
        values(p_id,answer_id,spelling->>'spelling',spelling->>'kind',(spelling->>'approved')::boolean,(spelling->>'ambiguous')::boolean);
    end loop;
    for source in select * from jsonb_array_elements(answer->'sources') loop
      select id into source_id from doksana_content.evidence where question_version_id=p_id and source_key=source#>>'{}';
      if source_id is null then raise invalid_parameter_value; end if;
      insert into doksana_content.answer_evidence(question_version_id,answer_id,evidence_id)values(p_id,answer_id,source_id);
    end loop;
  end loop;
end;
$$;
create function public.doksana_admin_command(p_hash text,p_request uuid,p_action text,p_payload jsonb) returns jsonb
language plpgsql security definer set search_path='' as $$
declare operator_id uuid; target uuid:=(p_payload->>'id')::uuid; signature text;
  receipt doksana_admin.receipts; old_value jsonb; new_value jsonb; result jsonb;
  version doksana_content.question_versions; publication doksana_game.daily_publications;
  new_question_key text; day date; expected integer:=(p_payload->>'expected')::integer;
begin
  operator_id:=doksana_admin.require_admin(p_hash);
  if p_request is null or p_payload is null or jsonb_typeof(p_payload)<>'object'
    or length(p_payload::text)>131072 or length(btrim(p_payload->>'reason')) not between 3 and 500
    or p_payload->>'reason' is null then raise invalid_parameter_value; end if;
  signature:=encode(sha256(convert_to(p_action||p_payload::text,'UTF8')),'hex');
  select * into receipt from doksana_admin.receipts where receipts.actor=operator_id and request_id=p_request;
  if found then
    if receipt.digest<>signature then raise sqlstate 'PT409' using message='İstek kimliği başka işlem için kullanılmış.'; end if;
    return receipt.result;
  end if;
  case p_action
  when 'create' then
    new_question_key:=p_payload->>'key';
    if new_question_key!~'^[A-Za-z0-9_.-]{1,80}$' or length(p_payload->>'topic') not between 1 and 120
      or length(p_payload->>'pool_group') not between 1 and 120 or length(p_payload->>'prompt') not between 1 and 2000
      or length(p_payload->>'scope_note') not between 1 and 4000 then raise invalid_parameter_value; end if;
    insert into doksana_content.questions(key,topic,pool_group)values(new_question_key,p_payload->>'topic',p_payload->>'pool_group');
    insert into doksana_content.question_versions(question_key,revision,prompt,scope_note)
      values(new_question_key,1,p_payload->>'prompt',p_payload->>'scope_note')returning id into target;
    new_value:=doksana_admin.version_detail(target);
  when 'clone' then
    old_value:=doksana_admin.version_detail(target);
    target:=doksana_admin.clone_version(target);new_value:=doksana_admin.version_detail(target);
  when 'save','publish' then
    select * into version from doksana_content.question_versions where id=target for update;
    if not found then raise insufficient_privilege; end if;
    if version.status='published' then raise sqlstate 'PT409' using message='Yayımlanmış sürüm kilitlidir; yeni revizyon oluşturun.'; end if;
    if expected is null or version.editor_revision<>expected then raise sqlstate 'PT409' using message='Soru sürümü güncel değil; yeniden yükleyin.'; end if;
    old_value:=doksana_admin.version_detail(target);
    if p_action='save' then perform doksana_admin.save_version(target,p_payload->'document');
    else
      if cardinality(doksana_content.publication_issues(target))>0 then raise sqlstate 'PT409' using message='Yayın kontrolleri tamamlanmadı.'; end if;
      update doksana_content.question_versions set status='published',editor_revision=editor_revision+1 where id=target;
    end if;
    new_value:=doksana_admin.version_detail(target);
  when 'schedule' then
    day:=(p_payload->>'day')::date;
    if day is null or day<(clock_timestamp() at time zone 'Europe/Istanbul')::date then raise sqlstate 'PT400' using message='Geçmiş güne yeni yayın bağlanamaz.'; end if;
    if jsonb_typeof(p_payload->'version_ids') is distinct from 'array' or jsonb_array_length(p_payload->'version_ids')<>5
      or length(p_payload->>'scoring_version') not between 1 and 80 or jsonb_typeof(p_payload->'is_demo') is distinct from 'boolean' then raise invalid_parameter_value; end if;
    if (select count(distinct question_key) from doksana_content.question_versions where id in(select value::uuid from jsonb_array_elements_text(p_payload->'version_ids')))<>5 then raise invalid_parameter_value; end if;
    if not(p_payload->>'is_demo')::boolean and exists(select 1 from doksana_content.question_versions v join doksana_content.questions q on q.key=v.question_key
      where v.id in(select value::uuid from jsonb_array_elements_text(p_payload->'version_ids')) and q.pool_group='prototype') then
      raise sqlstate 'PT400' using message='Sentetik içerik gerçek yayın olamaz.';
    end if;
    if target is null then
      insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)values(day,p_payload->>'scoring_version',(p_payload->>'is_demo')::boolean)returning id into target;
    else
      select * into publication from doksana_game.daily_publications where id=target for update;
      if not found then raise insufficient_privilege; end if;
      if publication.status='published' then raise sqlstate 'PT409' using message='Yayımlanmış beşli kilitlidir.'; end if;
      if expected is null or publication.revision<>expected then raise sqlstate 'PT409' using message='Takvim sürümü güncel değil.'; end if;
      old_value:=to_jsonb(publication)||(select jsonb_build_object('questions',jsonb_agg(to_jsonb(d)order by position))from doksana_game.daily_questions d where publication_id=target);
      update doksana_game.daily_publications set play_date=day,scoring_version=p_payload->>'scoring_version',is_demo=(p_payload->>'is_demo')::boolean,revision=revision+1 where id=target;
      delete from doksana_game.daily_questions where publication_id=target;
    end if;
    insert into doksana_game.daily_questions(publication_id,position,question_version_id)
      select target,ordinality,value::uuid from jsonb_array_elements_text(p_payload->'version_ids')with ordinality;
    select to_jsonb(p)||jsonb_build_object('questions',(select jsonb_agg(to_jsonb(d)order by position)from doksana_game.daily_questions d where publication_id=target)) into new_value from doksana_game.daily_publications p where id=target;
  when 'plan' then
    select * into publication from doksana_game.daily_publications where id=target for update;
    if not found then raise insufficient_privilege; end if;
    if publication.status='published' then raise sqlstate 'PT409' using message='Yayımlanmış beşli kilitlidir.'; end if;
    if expected is null or publication.revision<>expected then raise sqlstate 'PT409' using message='Takvim sürümü güncel değil.'; end if;
    if publication.play_date<(clock_timestamp() at time zone 'Europe/Istanbul')::date then raise sqlstate 'PT400' using message='Geçmiş güne yayın yapılamaz.'; end if;
    if (select count(*) from doksana_game.daily_questions where publication_id=target)<>5 or exists(select 1 from doksana_game.daily_questions d join doksana_content.question_versions v on v.id=d.question_version_id where d.publication_id=target and v.status<>'published') then raise sqlstate 'PT409' using message='Yayın için beş doğrulanmış sürüm gerekli.'; end if;
    old_value:=to_jsonb(publication);
    update doksana_game.daily_publications set status='published',revision=revision+1 where id=target returning to_jsonb(daily_publications) into new_value;
  else raise invalid_parameter_value;
  end case;
  result:=jsonb_build_object('id',target,'editor_revision',coalesce((new_value->>'editor_revision')::integer,(new_value->>'revision')::integer));
  insert into doksana_admin.audit(actor,action,target_id,before_value,after_value,reason)values(operator_id,p_action,target,old_value,new_value,btrim(p_payload->>'reason'));
  insert into doksana_admin.receipts(actor,request_id,digest,result)values(operator_id,p_request,signature,result);
  return result;
exception when unique_violation then raise sqlstate 'PT409' using message='Aynı soru, cevap, yazım veya gün zaten kayıtlı.';
  when invalid_parameter_value or invalid_text_representation or datetime_field_overflow or check_violation or not_null_violation or foreign_key_violation then raise sqlstate 'PT400' using message='İçerik alanları geçersiz.';
end;
$$;
create function public.doksana_admin_preview(p_hash text,p_id uuid,p_text text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare normalized text; matches integer; ambiguous boolean;
begin
  perform doksana_admin.require_admin(p_hash);
  if p_text is null or length(p_text) not between 1 and 120 then raise invalid_parameter_value; end if;
  if not exists(select 1 from doksana_content.question_versions where id=p_id) then raise insufficient_privilege; end if;
  normalized:=doksana_content.normalize_answer(p_text);
  select count(distinct answer_id),coalesce(bool_or(s.ambiguous),false) into matches,ambiguous from doksana_content.answer_spellings s
    where question_version_id=p_id and normalized_key=normalized and(approved or s.ambiguous);
  return jsonb_build_object('normalized',normalized,'outcome',case when ambiguous or matches>1 then 'ambiguous' when matches=1 then 'goal' else 'wrong' end,
    'matches',coalesce((select jsonb_agg(jsonb_build_object('answer',a.display_name,'points',a.points,'side',a.goal_side)) from doksana_content.answers a where a.id in
      (select answer_id from doksana_content.answer_spellings where question_version_id=p_id and normalized_key=normalized and(approved or answer_spellings.ambiguous))),'[]'::jsonb));
end;
$$;
revoke all on all functions in schema doksana_admin from public,anon,authenticated,service_role;
revoke all on function public.doksana_admin_command(text,uuid,text,jsonb),public.doksana_admin_preview(text,uuid,text) from public,anon,authenticated;
grant execute on function public.doksana_admin_command(text,uuid,text,jsonb),public.doksana_admin_preview(text,uuid,text) to service_role;
notify pgrst,'reload schema';
commit;
