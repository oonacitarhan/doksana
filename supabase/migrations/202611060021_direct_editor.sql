begin;
-- İnceleme onayı ürün akışından kaldırıldı; teknik puan/yazım sınırları korunur.
alter function doksana_content.publication_issues(uuid) rename to reviewed_publication_issues;
create function doksana_content.publication_issues(version_id uuid) returns text[]
language sql stable set search_path='' as $$
 select coalesce(array_agg(issue order by issue),'{}'::text[]) from unnest(doksana_content.reviewed_publication_issues(version_id))issue
 where issue not in ('Kapsam, tam cevap kümesi, alias ve kaynak incelemesi tamamlanmalı.','Her cevap en az bir kaynakla ilişkilendirilmeli.');
$$;
alter table doksana_content.question_versions alter column scope_reviewed set default true,
 alter column answers_reviewed set default true,alter column aliases_reviewed set default true,alter column evidence_reviewed set default true;
create function doksana_admin.prepare_question(p_id uuid) returns void
language plpgsql set search_path='' as $$
begin
 perform 1 from doksana_content.question_versions where id=p_id and status='draft' for update;
 if not found then return;end if;
 update doksana_content.question_versions set scope_reviewed=true,answers_reviewed=true,aliases_reviewed=true,evidence_reviewed=true where id=p_id;
 insert into doksana_content.answer_spellings(question_version_id,answer_id,spelling,kind)
 select p_id,id,display_name,'canonical' from doksana_content.answers where question_version_id=p_id
 on conflict(answer_id,spelling)do update set kind='canonical';
 with keys as(select normalized_key,count(distinct answer_id)>1 as collision from doksana_content.answer_spellings where question_version_id=p_id group by normalized_key)
 update doksana_content.answer_spellings s set approved=not k.collision,ambiguous=k.collision from keys k where s.question_version_id=p_id and s.normalized_key=k.normalized_key;
end;$$;
-- Önceden kaydedilmiş taslaklar da kullanıcının toplu onayı kapsamındadır.
select doksana_admin.prepare_question(id) from doksana_content.question_versions where status='draft' order by id;
alter function public.doksana_admin_command(text,uuid,text,jsonb) set schema doksana_admin;
alter function doksana_admin.doksana_admin_command(text,uuid,text,jsonb) rename to command_legacy;
revoke all on function doksana_admin.command_legacy(text,uuid,text,jsonb) from public,anon,authenticated,service_role;
create function public.doksana_admin_command(p_hash text,p_request uuid,p_action text,p_payload jsonb) returns jsonb
language plpgsql security definer set search_path='' as $$
declare actor_id uuid;result jsonb;item record;target uuid;
begin
 actor_id:=doksana_admin.require_admin(p_hash);
 if p_action='clone' then raise sqlstate 'PT400' using message='Yeni revizyon oluşturma kapalı.';end if;
 if exists(select 1 from doksana_admin.receipts where actor=actor_id and request_id=p_request)then
  return doksana_admin.command_legacy(p_hash,p_request,p_action,p_payload);
 end if;
 if p_action='plan' then
  target:=(p_payload->>'id')::uuid;
  perform 1 from doksana_game.daily_publications where id=target for update;
  for item in select v.id from doksana_content.question_versions v join doksana_game.daily_questions d on d.question_version_id=v.id where d.publication_id=target order by v.id for update of v loop
   perform doksana_admin.prepare_question(item.id);
   update doksana_content.question_versions set status='published',editor_revision=editor_revision+1 where id=item.id and status='draft';
  end loop;
 end if;
 result:=doksana_admin.command_legacy(p_hash,p_request,p_action,p_payload);
 if p_action in ('create','save')then
  perform doksana_admin.prepare_question((result->>'id')::uuid);
  update doksana_admin.audit set after_value=doksana_admin.version_detail((result->>'id')::uuid) where id=(select max(id)from doksana_admin.audit where actor=actor_id and action=p_action and target_id=(result->>'id')::uuid);
 end if;
 return result;
end;$$;
revoke all on function public.doksana_admin_command(text,uuid,text,jsonb) from public,anon,authenticated;
grant execute on function public.doksana_admin_command(text,uuid,text,jsonb) to service_role;
revoke all on function doksana_admin.prepare_question(uuid),doksana_content.reviewed_publication_issues(uuid),doksana_content.publication_issues(uuid) from public,anon,authenticated,service_role;
notify pgrst,'reload schema';
commit;
