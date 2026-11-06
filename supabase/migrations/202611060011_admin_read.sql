begin;
create schema doksana_admin;
revoke all on schema doksana_admin from public,anon,authenticated,service_role;
create table doksana_admin.members (
  player_id uuid primary key references doksana_auth.accounts(player_id) on delete cascade,
  granted_at timestamptz not null default clock_timestamp()
);
create table doksana_admin.audit (
  id bigint generated always as identity primary key,
  actor uuid references doksana_auth.accounts(player_id) on delete set null,
  action text not null,
  target_id uuid not null,
  before_value jsonb,
  after_value jsonb,
  reason text not null check(length(reason) between 3 and 500),
  created_at timestamptz not null default clock_timestamp()
);
create index on doksana_admin.audit(created_at);
alter table doksana_admin.members enable row level security;
alter table doksana_admin.audit enable row level security;
revoke all on all tables in schema doksana_admin from public,anon,authenticated,service_role;
alter table doksana_content.question_versions add column editor_revision integer not null default 0 check(editor_revision>=0);

-- İlk yetki yalnız DB sahibi tarafından kurulur; uygulamanın rol yükseltme yolu yoktur.
create function doksana_admin.set_member(p_user uuid,p_enabled boolean,p_reason text) returns void
language plpgsql set search_path='' as $$
declare player uuid; was_member boolean;
begin
  if p_enabled is null or p_reason is null or length(btrim(p_reason)) not between 3 and 500 then raise invalid_parameter_value; end if;
  select player_id into player from doksana_auth.accounts where user_id=p_user;
  if player is null then raise exception 'Önce Google ile uygulamaya giriş yapılmalı.'; end if;
  perform 1 from doksana_game.guests where id=player for update;
  was_member:=exists(select 1 from doksana_admin.members where player_id=player);
  if was_member=p_enabled then return; end if;
  if p_enabled then insert into doksana_admin.members(player_id)values(player);
  else delete from doksana_admin.members where player_id=player; end if;
  insert into doksana_admin.audit(action,target_id,before_value,after_value,reason)
    values(case when p_enabled then 'role_grant' else 'role_revoke' end,player,to_jsonb(was_member),to_jsonb(p_enabled),btrim(p_reason));
end;
$$;
create function doksana_admin.require_admin(p_hash text) returns uuid
language plpgsql set search_path='' as $$
declare player uuid;
begin
  player:=doksana_game.require_account(p_hash);
  perform 1 from doksana_admin.members where player_id=player for share;
  if not found then raise insufficient_privilege using message='Yönetici yetkisi gerekli.'; end if;
  return player;
end;
$$;
create function doksana_admin.version_detail(p_id uuid) returns jsonb
language sql stable set search_path='' as $$
  select jsonb_build_object('id',v.id,'key',v.question_key,'topic',q.topic,'pool_group',q.pool_group,
    'revision',v.revision,'editor_revision',v.editor_revision,'status',v.status,'prompt',v.prompt,'scope_note',v.scope_note,'editor_note',v.editor_note,
    'checks',jsonb_build_object('scope',v.scope_reviewed,'answers',v.answers_reviewed,'aliases',v.aliases_reviewed,'evidence',v.evidence_reviewed),
    'issues',to_jsonb(doksana_content.publication_issues(v.id)),
    'versions',(select jsonb_agg(item order by revision desc) from(select id,revision,status from doksana_content.question_versions where question_key=v.question_key order by revision desc limit 50)item),
    'sources',coalesce((select jsonb_agg(jsonb_build_object('key',source_key,'title',title,'url',url,'kind',source_kind,'checked_on',checked_on,'note',review_note) order by source_key) from doksana_content.evidence where question_version_id=v.id),'[]'::jsonb),
    'answers',coalesce((select jsonb_agg(jsonb_build_object('id',a.id,'kind',e.kind,'entity_name',e.canonical_name,'display_name',a.display_name,
      'tier',a.rarity_tier,'rationale',a.rarity_rationale,'confidence',a.rarity_confidence,'side',a.goal_side,
      'spellings',coalesce((select jsonb_agg(jsonb_build_object('spelling',s.spelling,'kind',s.kind,'approved',s.approved,'ambiguous',s.ambiguous) order by s.spelling) from doksana_content.answer_spellings s where s.answer_id=a.id),'[]'::jsonb),
      'sources',coalesce((select jsonb_agg(src.source_key order by src.source_key) from doksana_content.answer_evidence ae join doksana_content.evidence src on src.id=ae.evidence_id where ae.answer_id=a.id),'[]'::jsonb)) order by a.display_name,a.id)
      from doksana_content.answers a join doksana_content.entities e on e.id=a.entity_id where a.question_version_id=v.id),'[]'::jsonb))
  from doksana_content.question_versions v join doksana_content.questions q on q.key=v.question_key where v.id=p_id;
$$;
create function public.doksana_admin_read(p_hash text,p_view text,p_id uuid,p_cursor text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
  perform doksana_admin.require_admin(p_hash);
  case p_view
  when 'status' then return jsonb_build_object('admin',true);
  when 'detail' then
    result:=doksana_admin.version_detail(p_id);
    if result is null then raise insufficient_privilege using message='Soru bulunamadı.'; end if;
    return result;
  when 'list' then
    return (with page as(select q.key,q.topic,v.id,v.prompt,v.revision,v.editor_revision,v.status
      from doksana_content.questions q cross join lateral(select * from doksana_content.question_versions where question_key=q.key order by revision desc limit 1)v
      where p_cursor is null or q.key>p_cursor order by q.key limit 21)
      select jsonb_build_object('items',coalesce((select jsonb_agg(row_to_json(item) order by key) from(select * from page order by key limit 20)item),'[]'::jsonb),
        'next',case when(select count(*) from page)>20 then(select key from page order by key offset 19 limit 1)end));
  when 'calendar' then
    if p_cursor is not null and p_cursor!~'^\d{4}-\d{2}-\d{2}$' then raise invalid_parameter_value; end if;
    return (with page as(select p.id,p.play_date,p.status,p.is_demo,p.revision,p.scoring_version,p.opens_at,p.closes_at,
      case when p.status='draft' then 'draft' when clock_timestamp()<p.opens_at then 'scheduled' when clock_timestamp()<p.closes_at then 'live' else 'archive' end as phase,
      (select jsonb_agg(jsonb_build_object('position',d.position,'version_id',d.question_version_id,'key',v.question_key,'prompt',v.prompt) order by d.position) from doksana_game.daily_questions d join doksana_content.question_versions v on v.id=d.question_version_id where d.publication_id=p.id)questions
      from doksana_game.daily_publications p where p_cursor is null or p.play_date<p_cursor::date order by p.play_date desc limit 21)
      select jsonb_build_object('items',coalesce((select jsonb_agg(row_to_json(item) order by play_date desc) from(select * from page order by play_date desc limit 20)item),'[]'::jsonb),
        'next',case when(select count(*) from page)>20 then(select play_date::text from page order by play_date desc offset 19 limit 1)end,'server_now',clock_timestamp()));
  when 'audit' then
    if p_cursor is not null and p_cursor!~'^[0-9]{1,18}$' then raise invalid_parameter_value; end if;
    return (with page as(select a.id,a.action,a.target_id,a.before_value,a.after_value,a.reason,a.created_at,
      coalesce(p.display_name,case when a.action in ('role_grant','role_revoke') then 'Veritabanı yöneticisi' when a.actor is null then 'Silinmiş yönetici' else 'Yönetici' end) as actor_name
      from doksana_admin.audit a left join doksana_auth.profiles p on p.player_id=a.actor
      where p_cursor is null or a.id<p_cursor::bigint order by a.id desc limit 21)
      select jsonb_build_object('items',coalesce((select jsonb_agg(row_to_json(item) order by id desc) from(select * from page order by id desc limit 20)item),'[]'::jsonb),
        'next',case when(select count(*) from page)>20 then(select id::text from page order by id desc offset 19 limit 1)end));
  else raise invalid_parameter_value;
  end case;
end;
$$;
revoke all on all functions in schema doksana_admin from public,anon,authenticated,service_role;
alter default privileges in schema doksana_admin revoke execute on functions from public;
revoke all on function public.doksana_admin_read(text,text,uuid,text) from public,anon,authenticated;
grant execute on function public.doksana_admin_read(text,text,uuid,text) to service_role;
notify pgrst,'reload schema';
commit;
