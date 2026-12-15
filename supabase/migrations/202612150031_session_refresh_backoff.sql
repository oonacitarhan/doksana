begin;
create or replace function public.doksana_get_session(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz;
begin
  at_time := clock_timestamp();
  delete from doksana_auth.sessions where session_hash = p_hash and expires_at <= at_time;
  return coalesce((select jsonb_build_object(
    'user_id', s.user_id,
    'owner_hash', g.session_hash,
    'token_cipher', s.token_cipher,
    'version', s.version,
    'expires_at', s.expires_at,
    'needs_refresh', s.access_expires_at <= at_time + interval '30 seconds',
    'refresh_in_progress', coalesce(s.refresh_until > at_time, false)
  )
    from doksana_auth.sessions s
    join doksana_auth.accounts a on a.user_id = s.user_id
    join doksana_game.guests g on g.id = a.player_id
    where s.session_hash = p_hash and s.expires_at > at_time), 'null'::jsonb);
end;
$$;

create or replace function public.doksana_begin_refresh(p_hash text, p_version integer, p_lease uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_auth.sessions; at_time timestamptz; owner_hash text;
begin
  select * into item from doksana_auth.sessions where session_hash = p_hash for update;
  at_time := clock_timestamp();
  if not found or item.expires_at <= at_time then raise insufficient_privilege using message = 'Oturum sona erdi.'; end if;
  if p_lease is null or p_version is null then return jsonb_build_object('acquired', false); end if;
  if item.version <> p_version or item.refresh_until > at_time then
    select g.session_hash into owner_hash
      from doksana_auth.accounts a
      join doksana_game.guests g on g.id = a.player_id
      where a.user_id = item.user_id;
    return jsonb_build_object(
      'acquired', false,
      'session', jsonb_build_object(
        'user_id', item.user_id,
        'owner_hash', owner_hash,
        'token_cipher', item.token_cipher,
        'version', item.version,
        'expires_at', item.expires_at,
        'needs_refresh', item.access_expires_at <= at_time + interval '30 seconds',
        'refresh_in_progress', coalesce(item.refresh_until > at_time, false)
      )
    );
  end if;
  update doksana_auth.sessions set refresh_lease = p_lease, refresh_until = at_time + interval '15 seconds' where session_hash = p_hash;
  return jsonb_build_object('acquired', true);
end;
$$;

drop function public.doksana_finish_refresh(text, uuid, uuid, text, timestamptz);
create function public.doksana_finish_refresh(p_hash text, p_lease uuid, p_user uuid,
  p_token_cipher text, p_access_expires timestamptz) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_auth.sessions; at_time timestamptz; owner_hash text;
begin
  select * into item from doksana_auth.sessions where session_hash = p_hash for update;
  at_time := clock_timestamp();
  if not found or p_lease is null or item.expires_at <= at_time or item.refresh_lease is distinct from p_lease
    or item.refresh_until <= at_time or item.user_id is distinct from p_user then
    raise insufficient_privilege using message = 'Oturum yenileme artık geçerli değil.';
  end if;
  if p_access_expires is null or p_access_expires <= at_time or p_access_expires > at_time + interval '1 day' then
    raise sqlstate 'PT400' using message = 'Oturum süresi geçersiz.';
  end if;
  update doksana_auth.sessions set token_cipher = p_token_cipher, access_expires_at = p_access_expires,
    version = version + 1, refresh_lease = null, refresh_until = null
    where session_hash = p_hash
    returning * into item;
  select g.session_hash into owner_hash
    from doksana_auth.accounts a
    join doksana_game.guests g on g.id = a.player_id
    where a.user_id = item.user_id;
  return jsonb_build_object(
    'user_id', item.user_id,
    'owner_hash', owner_hash,
    'token_cipher', item.token_cipher,
    'version', item.version,
    'expires_at', item.expires_at,
    'needs_refresh', item.access_expires_at <= at_time + interval '30 seconds',
    'refresh_in_progress', false
  );
end;
$$;

revoke all on function public.doksana_get_session(text), public.doksana_begin_refresh(text,integer,uuid),
  public.doksana_finish_refresh(text,uuid,uuid,text,timestamptz) from public, anon, authenticated;
grant execute on function public.doksana_get_session(text), public.doksana_begin_refresh(text,integer,uuid),
  public.doksana_finish_refresh(text,uuid,uuid,text,timestamptz) to service_role;
commit;
