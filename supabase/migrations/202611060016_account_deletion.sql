begin;
-- Yalnız bekleyen silmeler kimlik taşır; tamamlanınca iş kaydı da silinir.
create table doksana_auth.deletions (
  job uuid primary key default gen_random_uuid(),
  user_id uuid not null unique references doksana_auth.accounts(user_id) on delete cascade,
  requested_at timestamptz not null default clock_timestamp(),
  lease uuid,
  lease_until timestamptz,
  check((lease is null)=(lease_until is null))
);
alter table doksana_auth.deletions enable row level security;
revoke all on doksana_auth.deletions from public,anon,authenticated,service_role;
create index on doksana_auth.deletions(requested_at);
create index on doksana_admin.audit(actor);
create index on doksana_admin.audit(target_id);
create index on doksana_auth.oauth_attempts(completed_user);

-- Var olan sahiplik/claim motoru aynen korunur; silme sırasında yeniden giriş kapalıdır.
alter function public.doksana_link_account(uuid,text,uuid) set schema doksana_auth;
alter function doksana_auth.doksana_link_account(uuid,text,uuid) rename to link_account_base;
revoke all on function doksana_auth.link_account_base(uuid,text,uuid) from public,anon,authenticated,service_role;
create function public.doksana_link_account(p_user uuid,p_guest_hash text,p_round uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
begin
  if p_user is null then raise invalid_parameter_value; end if;
  perform pg_advisory_xact_lock(hashtextextended(p_user::text,4191));
  if exists(select 1 from doksana_auth.deletions where user_id=p_user) then
    raise sqlstate 'PT409' using message='Hesap siliniyor.';
  end if;
  return doksana_auth.link_account_base(p_user,p_guest_hash,p_round);
end;
$$;
create function public.doksana_request_deletion(p_hash text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare user_key uuid; player uuid; job_key uuid;
begin
  select a.user_id,a.player_id into user_key,player from doksana_auth.accounts a
    join doksana_game.guests g on g.id=a.player_id where g.session_hash=p_hash;
  if not found then raise insufficient_privilege; end if;
  perform pg_advisory_xact_lock(hashtextextended(user_key::text,4191));
  perform 1 from doksana_game.guests where id=player for update;
  insert into doksana_auth.deletions(user_id)values(user_key)
    on conflict(user_id)do update set user_id=excluded.user_id returning job into job_key;
  delete from doksana_auth.sessions where user_id=user_key;
  -- Kamu listesinde silme bekleyen profil görünmez.
  delete from doksana_auth.profiles where player_id=player;
  return jsonb_build_object('job',job_key);
end;
$$;
create function public.doksana_claim_deletions(p_lease uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
  if p_lease is null then raise invalid_parameter_value; end if;
  with picked as(select job from doksana_auth.deletions where lease_until is null or lease_until<=clock_timestamp()
    order by requested_at limit 5 for update skip locked),
  claimed as(update doksana_auth.deletions d set lease=p_lease,lease_until=clock_timestamp()+interval '2 minutes'
    from picked p where d.job=p.job returning d.job,d.user_id)
  select coalesce(jsonb_agg(jsonb_build_object('job',job,'user_id',user_id)),'[]'::jsonb)into result from claimed;
  return result;
end;
$$;
create function public.doksana_finish_deletion(p_job uuid,p_lease uuid) returns void
language plpgsql security definer set search_path='' as $$
declare item doksana_auth.deletions; player uuid; owner_hash text;
begin
  select * into item from doksana_auth.deletions where job=p_job;
  if not found then return; end if;
  perform pg_advisory_xact_lock(hashtextextended(item.user_id::text,4191));
  select * into item from doksana_auth.deletions where job=p_job for update;
  if not found then return; end if;
  if p_lease is null or item.lease is distinct from p_lease or item.lease_until<=clock_timestamp() then raise insufficient_privilege; end if;
  select g.id,g.session_hash into player,owner_hash from doksana_game.guests g
    join doksana_auth.accounts a on a.player_id=g.id where a.user_id=item.user_id for update of g;
  delete from doksana_auth.oauth_attempts where completed_user=item.user_id or guest_hash=owner_hash;
  delete from doksana_admin.audit where actor=player or target_id=player;
  -- FK zinciri: hesap, rol/makbuz, profil, cihazlar, resmî/antrenman turları ve özetleri.
  delete from doksana_game.guests where id=player;
end;
$$;
revoke all on function public.doksana_link_account(uuid,text,uuid),public.doksana_request_deletion(text),
  public.doksana_claim_deletions(uuid),public.doksana_finish_deletion(uuid,uuid) from public,anon,authenticated;
grant execute on function public.doksana_link_account(uuid,text,uuid),public.doksana_request_deletion(text),
  public.doksana_claim_deletions(uuid),public.doksana_finish_deletion(uuid,uuid) to service_role;
notify pgrst,'reload schema';
commit;
