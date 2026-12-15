begin;
-- Ağ, giriş, oturum okuma ve oyuncu kotasını tek RPC çağrısında birleştirir.
create function public.doksana_request_guard(
  p_network_bucket text default null,
  p_login_bucket text default null,
  p_session_hash text default null,
  p_guest_hash text default null,
  p_actor_scope text default null,
  p_actor_bucket text default null
) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  rate_result jsonb;
  session_json jsonb := null;
  actor_hash text := null;
begin
  if p_network_bucket is not null and p_network_bucket !~ '^[a-f0-9]{64}$' then raise invalid_parameter_value; end if;
  if p_login_bucket is not null and p_login_bucket !~ '^[a-f0-9]{64}$' then raise invalid_parameter_value; end if;
  if p_session_hash is not null and p_session_hash !~ '^[a-f0-9]{64}$' then raise invalid_parameter_value; end if;
  if p_guest_hash is not null and p_guest_hash !~ '^[a-f0-9]{64}$' then raise invalid_parameter_value; end if;
  if p_actor_scope is not null and p_actor_scope not in ('play', 'account', 'admin') then raise invalid_parameter_value; end if;
  if p_actor_bucket is not null and (p_actor_scope is null or p_actor_bucket !~ '^[a-f0-9]{64}$') then raise invalid_parameter_value; end if;
  if p_session_hash is not null and p_guest_hash is not null then raise invalid_parameter_value; end if;

  if p_network_bucket is not null then
    rate_result := public.doksana_rate_check(p_network_bucket, 'network');
    if coalesce((rate_result->>'allowed')::boolean, false) is not true then
      return jsonb_build_object('allowed', false, 'retry_after', (rate_result->>'retry_after')::integer, 'scope', 'network', 'session', null);
    end if;
  end if;

  if p_login_bucket is not null then
    rate_result := public.doksana_rate_check(p_login_bucket, 'login');
    if coalesce((rate_result->>'allowed')::boolean, false) is not true then
      return jsonb_build_object('allowed', false, 'retry_after', (rate_result->>'retry_after')::integer, 'scope', 'login', 'session', null);
    end if;
  end if;

  if p_session_hash is not null then
    delete from doksana_auth.sessions where session_hash = p_session_hash and expires_at <= clock_timestamp();
    select
      jsonb_build_object(
        'user_id', s.user_id,
        'owner_hash', g.session_hash,
        'token_cipher', s.token_cipher,
        'version', s.version,
        'expires_at', s.expires_at,
        'needs_refresh', s.access_expires_at <= clock_timestamp() + interval '30 seconds'
      ),
      g.session_hash
    into session_json, actor_hash
    from doksana_auth.sessions s
    join doksana_auth.accounts a on a.user_id = s.user_id
    join doksana_game.guests g on g.id = a.player_id
    where s.session_hash = p_session_hash and s.expires_at > clock_timestamp();

    if session_json is null then
      return jsonb_build_object('allowed', true, 'retry_after', 0, 'session', null);
    end if;

    update doksana_game.guests set last_seen_at = clock_timestamp()
      where session_hash = actor_hash and last_seen_at < clock_timestamp() - interval '1 minute';

    if p_actor_bucket is not null then
      rate_result := public.doksana_rate_check(p_actor_bucket, p_actor_scope);
      if coalesce((rate_result->>'allowed')::boolean, false) is not true then
        return jsonb_build_object('allowed', false, 'retry_after', (rate_result->>'retry_after')::integer, 'scope', p_actor_scope, 'session', null);
      end if;
    end if;

    return jsonb_build_object('allowed', true, 'retry_after', 0, 'session', session_json);
  end if;

  if p_guest_hash is not null then
    update doksana_game.guests set last_seen_at = clock_timestamp()
      where session_hash = p_guest_hash and last_seen_at < clock_timestamp() - interval '1 minute';

    if p_actor_bucket is not null then
      rate_result := public.doksana_rate_check(p_actor_bucket, p_actor_scope);
      if coalesce((rate_result->>'allowed')::boolean, false) is not true then
        return jsonb_build_object('allowed', false, 'retry_after', (rate_result->>'retry_after')::integer, 'scope', p_actor_scope, 'session', null);
      end if;
    end if;
  end if;

  return jsonb_build_object('allowed', true, 'retry_after', 0, 'session', null);
end;
$$;

revoke all on function public.doksana_request_guard(text, text, text, text, text, text) from public, anon, authenticated;
grant execute on function public.doksana_request_guard(text, text, text, text, text, text) to service_role;
notify pgrst, 'reload schema';
commit;
