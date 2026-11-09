begin;
-- Yayımdaki beşli yalnız hiçbir sorusu başlamamışken, tek işlemde değiştirilebilir.
-- Geçici izin satırı sadece bu transaction/backend için geçerlidir; RPC rolüne kapalıdır.
create table doksana_admin.publication_replacements (
  publication_id uuid primary key references doksana_game.daily_publications(id),
  transaction_id bigint not null,
  backend_pid integer not null
);
alter table doksana_admin.publication_replacements enable row level security;
revoke all on doksana_admin.publication_replacements from public,anon,authenticated,service_role;

-- Hesabı silinen oyuncunun turu kalksa bile başlamış yayın yeniden açılmaz.
-- FK eklenmez: başlangıç turu kilitledikten sonra yayın üst satırını beklememeli.
-- Yayımlanmış yayınlar silinemez; bu kayıt oyuncu kimliği veya cevabı içermez.
create table doksana_admin.publication_plays (publication_id uuid primary key);
alter table doksana_admin.publication_plays enable row level security;
revoke all on doksana_admin.publication_plays from public,anon,authenticated,service_role;
-- Mevcut başlangıçları işaretleme ile trigger kurulumu arasında boşluk bırakma.
lock table doksana_game.round_questions in share row exclusive mode;
insert into doksana_admin.publication_plays
  select distinct r.publication_id from doksana_game.rounds r
  where r.publication_id is not null and (exists(select 1 from doksana_game.round_questions q where q.round_id=r.id and q.started_at is not null)
    or exists(select 1 from doksana_game.official_results o where o.round_id=r.id));
create function doksana_admin.record_publication_play() returns trigger
language plpgsql set search_path='' as $$
begin
  insert into doksana_admin.publication_plays(publication_id)
    select publication_id from doksana_game.rounds where id=new.round_id and publication_id is not null
    on conflict(publication_id) do nothing;
  return new;
end;$$;
create trigger record_publication_play after insert or update of started_at on doksana_game.round_questions
  for each row when(new.started_at is not null) execute function doksana_admin.record_publication_play();

create or replace function doksana_game.guard_daily_publication() returns trigger
language plpgsql set search_path='' as $$
begin
  if tg_op<>'INSERT' and old.status='published' then
    if tg_op<>'UPDATE' then raise exception 'Yayımlanmış günlük beşli değiştirilemez.'; end if;
    if new.status<>'draft' or new.published_at is not null
      or new.id<>old.id or new.play_date<>old.play_date or new.revision<>old.revision
      or new.scoring_version<>old.scoring_version or new.is_demo<>old.is_demo
      or not exists(select 1 from doksana_admin.publication_replacements
        where publication_id=old.id and transaction_id=txid_current() and backend_pid=pg_backend_pid()) then
      raise exception 'Yayımlanmış günlük beşli değiştirilemez.';
    end if;
    return new;
  end if;
  if tg_op='DELETE' then return old; end if;
  if new.status='published' then
    if (select count(*) from doksana_game.daily_questions where publication_id=new.id)<>5 then
      raise exception 'Günlük yayın tam beş soru içermeli.';
    end if;
    if exists(select 1 from doksana_game.daily_questions q join doksana_content.question_versions v on v.id=q.question_version_id
      where q.publication_id=new.id and v.status<>'published') then
      raise exception 'Günlük yayının bütün soru sürümleri yayımlanmış olmalı.';
    end if;
    new.published_at:=clock_timestamp();
  end if;
  return new;
end;$$;

create function doksana_admin.replacement_blocker(p_id uuid) returns text
language sql set search_path='' as $$
  select case
    when p.status<>'published' then 'Yalnız planlanmış veya yayındaki beşli değiştirilebilir.'
    when p.play_date<(clock_timestamp() at time zone 'Europe/Istanbul')::date then 'Geçmiş günün beşlisi değiştirilemez.'
    when exists(select 1 from doksana_admin.publication_plays where publication_id=p.id)
      or exists(select 1 from doksana_game.rounds r join doksana_game.round_questions q on q.round_id=r.id
      where r.publication_id=p.id and (q.started_at is not null or q.status<>'ready' or q.points<>0
        or q.deadline is not null or q.finalized_at is not null or q.accepted_answer_id is not null))
      or exists(select 1 from doksana_game.rounds r join doksana_game.official_results o on o.round_id=r.id where r.publication_id=p.id)
      or exists(select 1 from doksana_game.rounds r join doksana_game.submissions s on s.round_id=r.id where r.publication_id=p.id)
      then 'Bu beşlide bir oyun başlamış. Yeni soruları başka bir güne planlayın.'
    when exists(select 1 from doksana_game.rounds r where r.publication_id=p.id
      and (select count(*) from doksana_game.round_questions q where q.round_id=r.id)<>5)
      then 'Açılmış turun beş sorusu eksik; beşli değiştirilemez.'
  end from doksana_game.daily_publications p where p.id=p_id;
$$;

create function doksana_admin.replace_unplayed(p_hash text,p_request uuid,p_payload jsonb) returns jsonb
language plpgsql set search_path='' as $$
declare actor_id uuid; target uuid; expected integer; signature text; receipt doksana_admin.receipts;
  publication doksana_game.daily_publications; item record; blocker text; before_value jsonb; after_value jsonb; result jsonb;
begin
  actor_id:=doksana_admin.require_admin(p_hash);
  if p_request is null or p_payload is null or jsonb_typeof(p_payload)<>'object' or length(p_payload::text)>131072
    or p_payload->>'reason' is null or length(btrim(p_payload->>'reason')) not between 3 and 500
    or jsonb_typeof(p_payload->'version_ids') is distinct from 'array' or jsonb_array_length(p_payload->'version_ids')<>5 then
    raise invalid_parameter_value;
  end if;
  target:=(p_payload->>'id')::uuid; expected:=(p_payload->>'expected')::integer;
  if target is null or expected is null or expected<1 then raise invalid_parameter_value; end if;
  signature:=encode(sha256(convert_to('replace'||p_payload::text,'UTF8')),'hex');
  perform pg_advisory_xact_lock(hashtextextended('doksana:replace:'||actor_id::text||':'||p_request::text,4195));
  select * into receipt from doksana_admin.receipts where actor=actor_id and request_id=p_request;
  if found then
    if receipt.digest<>signature then raise sqlstate 'PT409' using message='İstek kimliği başka işlem için kullanılmış.'; end if;
    return receipt.result;
  end if;
  -- FOR UPDATE, yeni tur INSERT'inin FK kilidini de bekletir. Oyun yolları önce
  -- turu sonra sorularını kilitler; aynı sırayı izleyip saat/uygunluğu sonra okuruz.
  select * into publication from doksana_game.daily_publications where id=target for update;
  if not found then raise insufficient_privilege; end if;
  if publication.revision<>expected then raise sqlstate 'PT409' using message='Takvim sürümü güncel değil; yeniden yükleyin.'; end if;
  perform 1 from doksana_game.rounds where publication_id=target order by id for update;
  perform 1 from doksana_game.round_questions q join doksana_game.rounds r on r.id=q.round_id
    where r.publication_id=target order by q.round_id,q.position for update of q;
  blocker:=doksana_admin.replacement_blocker(target);
  if blocker is not null then raise sqlstate 'PT409' using message=blocker; end if;
  if (select count(distinct question_key) from doksana_content.question_versions
    where id in(select value::uuid from jsonb_array_elements_text(p_payload->'version_ids')))<>5 then raise invalid_parameter_value; end if;
  if not publication.is_demo and exists(select 1 from doksana_content.question_versions v join doksana_content.questions q on q.key=v.question_key
    where v.id in(select value::uuid from jsonb_array_elements_text(p_payload->'version_ids')) and q.pool_group='prototype') then
    raise sqlstate 'PT400' using message='Sentetik içerik gerçek yayın olamaz.';
  end if;
  before_value:=to_jsonb(publication)||jsonb_build_object('questions',(select jsonb_agg(to_jsonb(q) order by position)
    from doksana_game.daily_questions q where publication_id=target));
  for item in select id from doksana_content.question_versions
    where id in(select value::uuid from jsonb_array_elements_text(p_payload->'version_ids')) order by id for update loop
    perform doksana_admin.prepare_question(item.id);
    if cardinality(doksana_content.publication_issues(item.id))>0 then
      raise sqlstate 'PT409' using message='Seçilen sorunun yayın koşulları eksik.';
    end if;
    update doksana_content.question_versions set status='published',editor_revision=editor_revision+1 where id=item.id and status='draft';
  end loop;
  if publication.play_date<(clock_timestamp() at time zone 'Europe/Istanbul')::date then
    raise sqlstate 'PT409' using message='Geçmiş günün beşlisi değiştirilemez.';
  end if;
  insert into doksana_admin.publication_replacements values(target,txid_current(),pg_backend_pid());
  update doksana_game.daily_publications set status='draft',published_at=null where id=target;
  delete from doksana_game.daily_questions where publication_id=target;
  insert into doksana_game.daily_questions(publication_id,position,question_version_id)
    select target,ordinality,value::uuid from jsonb_array_elements_text(p_payload->'version_ids') with ordinality;
  update doksana_game.round_questions q set question_version_id=d.question_version_id,revision=q.revision+1
    from doksana_game.rounds r,doksana_game.daily_questions d
    where q.round_id=r.id and r.publication_id=target and d.publication_id=target and d.position=q.position;
  update doksana_game.rounds set revision=revision+1 where publication_id=target;
  update doksana_game.daily_publications set status='published',revision=revision+1 where id=target returning * into publication;
  delete from doksana_admin.publication_replacements where publication_id=target;
  after_value:=to_jsonb(publication)||jsonb_build_object('questions',(select jsonb_agg(to_jsonb(q) order by position)
    from doksana_game.daily_questions q where publication_id=target));
  result:=jsonb_build_object('id',target,'editor_revision',publication.revision);
  insert into doksana_admin.audit(actor,action,target_id,before_value,after_value,reason)
    values(actor_id,'replace',target,before_value,after_value,btrim(p_payload->>'reason'));
  insert into doksana_admin.receipts(actor,request_id,digest,result)values(actor_id,p_request,signature,result);
  return result;
exception when invalid_parameter_value or invalid_text_representation or numeric_value_out_of_range or check_violation
  or not_null_violation or foreign_key_violation or unique_violation then
  raise sqlstate 'PT400' using message='Beş farklı, yayına uygun soru ve güncel takvim sürümü gerekli.';
end;$$;

alter function public.doksana_admin_command(text,uuid,text,jsonb) set schema doksana_admin;
alter function doksana_admin.doksana_admin_command(text,uuid,text,jsonb) rename to command_before_replacement;
create function public.doksana_admin_command(p_hash text,p_request uuid,p_action text,p_payload jsonb) returns jsonb
language plpgsql security definer set search_path='' as $$
begin
  if p_action='replace' then return doksana_admin.replace_unplayed(p_hash,p_request,p_payload); end if;
  return doksana_admin.command_before_replacement(p_hash,p_request,p_action,p_payload);
end;$$;

alter function public.doksana_admin_read(text,text,uuid,text) set schema doksana_admin;
alter function doksana_admin.doksana_admin_read(text,text,uuid,text) rename to read_before_replacement;
create function public.doksana_admin_read(p_hash text,p_view text,p_id uuid,p_cursor text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
  result:=doksana_admin.read_before_replacement(p_hash,p_view,p_id,p_cursor);
  if p_view='calendar' then
    result:=jsonb_set(result,'{items}',coalesce((select jsonb_agg(item||jsonb_build_object(
      'can_replace',blocker is null,'replacement_blocked_reason',blocker) order by item->>'play_date' desc)
      from jsonb_array_elements(result->'items') item
      cross join lateral(select doksana_admin.replacement_blocker((item->>'id')::uuid) as blocker)b),'[]'::jsonb));
  end if;
  return result;
end;$$;

revoke all on function doksana_admin.record_publication_play(),doksana_admin.replacement_blocker(uuid),doksana_admin.replace_unplayed(text,uuid,jsonb),
  doksana_admin.command_before_replacement(text,uuid,text,jsonb),doksana_admin.read_before_replacement(text,text,uuid,text)
  from public,anon,authenticated,service_role;
revoke all on function public.doksana_admin_command(text,uuid,text,jsonb),public.doksana_admin_read(text,text,uuid,text) from public,anon,authenticated;
grant execute on function public.doksana_admin_command(text,uuid,text,jsonb),public.doksana_admin_read(text,text,uuid,text) to service_role;
notify pgrst,'reload schema';
commit;
