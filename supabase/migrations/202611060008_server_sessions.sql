begin;
create table doksana_auth.oauth_attempts (
  state_hash text primary key check (state_hash ~ '^[a-f0-9]{64}$'),
  browser_hash text not null check (browser_hash ~ '^[a-f0-9]{64}$'),
  verifier_cipher text check (length(verifier_cipher) between 20 and 1024),
  rate_hash text not null check (rate_hash ~ '^[a-f0-9]{64}$'),
  guest_hash text check (guest_hash ~ '^[a-f0-9]{64}$'),
  guest_round_id uuid references doksana_game.rounds(id) on delete set null,
  return_path text not null check (return_path in ('/', '/hesap')),
  created_at timestamptz not null,
  expires_at timestamptz not null,
  consumed_at timestamptz,
  completed_at timestamptz,
  completed_user uuid,
  session_hash text,
  claim_outcome text
);
create index on doksana_auth.oauth_attempts(rate_hash, created_at);
create index on doksana_auth.oauth_attempts(expires_at);
create index on doksana_auth.oauth_attempts(guest_round_id);
create table doksana_auth.sessions (
  session_hash text primary key check (session_hash ~ '^[a-f0-9]{64}$'),
  user_id uuid not null references doksana_auth.accounts(user_id) on delete cascade,
  token_cipher text not null check (length(token_cipher) between 20 and 33000),
  access_expires_at timestamptz not null,
  created_at timestamptz not null,
  expires_at timestamptz not null,
  version integer not null default 0 check (version >= 0),
  refresh_lease uuid,
  refresh_until timestamptz,
  check ((refresh_lease is null) = (refresh_until is null))
);
create index on doksana_auth.sessions(user_id);
create index on doksana_auth.sessions(expires_at);
alter table doksana_auth.oauth_attempts enable row level security;
alter table doksana_auth.sessions enable row level security;
revoke all on doksana_auth.oauth_attempts, doksana_auth.sessions from public, anon, authenticated, service_role;

create function public.doksana_purge_auth() returns bigint
language plpgsql security definer set search_path = '' as $$
declare deleted bigint; total bigint;
begin
  with expired as (select state_hash from doksana_auth.oauth_attempts where expires_at <= clock_timestamp() order by expires_at limit 100)
    delete from doksana_auth.oauth_attempts a using expired e where a.state_hash = e.state_hash;
  get diagnostics total = row_count;
  with expired as (select session_hash from doksana_auth.sessions where expires_at <= clock_timestamp() order by expires_at limit 100)
    delete from doksana_auth.sessions s using expired e where s.session_hash = e.session_hash;
  get diagnostics deleted = row_count;
  return total + deleted;
end;
$$;

create function public.doksana_begin_oauth(p_state_hash text, p_browser_hash text, p_verifier_cipher text,
  p_rate_hash text, p_guest_hash text, p_return_path text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz; selected_round uuid;
begin
  perform public.doksana_purge_auth();
  perform pg_advisory_xact_lock(hashtextextended(p_rate_hash, 4192));
  at_time := clock_timestamp();
  if (select count(*) from doksana_auth.oauth_attempts where rate_hash = p_rate_hash
    and created_at > at_time - interval '10 minutes') >= 20 then
    raise sqlstate 'PT429' using message = 'Çok sık giriş denemesi. Biraz sonra yeniden deneyin.';
  end if;
  select r.id into selected_round from doksana_game.rounds r
    join doksana_game.guests g on g.id = r.guest_id
    join doksana_game.daily_publications p on p.id = r.publication_id
    where g.session_hash = p_guest_hash and r.mode = 'official'
      and p.play_date = (at_time at time zone 'Europe/Istanbul')::date;
  insert into doksana_auth.oauth_attempts(state_hash, browser_hash, verifier_cipher, rate_hash, guest_hash,
    guest_round_id, return_path, created_at, expires_at)
    values (p_state_hash, p_browser_hash, p_verifier_cipher, p_rate_hash, p_guest_hash,
      selected_round, p_return_path, at_time, at_time + interval '10 minutes');
  return jsonb_build_object('expires_at', at_time + interval '10 minutes');
end;
$$;

create function public.doksana_consume_oauth(p_state_hash text, p_browser_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_auth.oauth_attempts;
begin
  select * into item from doksana_auth.oauth_attempts where state_hash = p_state_hash and browser_hash = p_browser_hash for update;
  if not found or item.consumed_at is not null or item.expires_at <= clock_timestamp() then
    raise insufficient_privilege using message = 'Giriş verisi geçersiz veya süresi doldu.';
  end if;
  update doksana_auth.oauth_attempts set consumed_at = clock_timestamp(), verifier_cipher = null where state_hash = p_state_hash;
  return jsonb_build_object('verifier_cipher', item.verifier_cipher, 'return_path', item.return_path);
end;
$$;

create function public.doksana_complete_login(p_state_hash text, p_browser_hash text, p_user uuid,
  p_session_hash text, p_token_cipher text, p_access_expires timestamptz) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_auth.oauth_attempts; account jsonb; at_time timestamptz;
begin
  select * into item from doksana_auth.oauth_attempts where state_hash = p_state_hash and browser_hash = p_browser_hash for update;
  if not found or item.consumed_at is null or item.expires_at <= clock_timestamp() then
    raise insufficient_privilege using message = 'Giriş verisi geçersiz veya süresi doldu.';
  end if;
  if item.completed_at is not null then
    if item.completed_user = p_user and item.session_hash = p_session_hash
      and exists (select 1 from doksana_auth.sessions where session_hash = p_session_hash) then
      return jsonb_build_object('claim', item.claim_outcome);
    end if;
    raise insufficient_privilege using message = 'Giriş daha önce tamamlandı.';
  end if;
  account := public.doksana_link_account(p_user, item.guest_hash, item.guest_round_id);
  at_time := clock_timestamp();
  if p_access_expires is null or p_access_expires <= at_time or p_access_expires > at_time + interval '1 day' then
    raise sqlstate 'PT400' using message = 'Oturum süresi geçersiz.';
  end if;
  insert into doksana_auth.sessions(session_hash, user_id, token_cipher, access_expires_at, created_at, expires_at)
    values (p_session_hash, p_user, p_token_cipher, p_access_expires, at_time, at_time + interval '30 days');
  update doksana_auth.oauth_attempts set completed_at = at_time, completed_user = p_user,
    session_hash = p_session_hash, claim_outcome = account->>'claim' where state_hash = p_state_hash;
  return jsonb_build_object('claim', account->>'claim');
end;
$$;

create function public.doksana_get_session(p_hash text) returns jsonb
language plpgsql security definer set search_path = '' as $$
begin
  delete from doksana_auth.sessions where session_hash = p_hash and expires_at <= clock_timestamp();
  return coalesce((select jsonb_build_object('user_id', s.user_id, 'owner_hash', g.session_hash, 'token_cipher', s.token_cipher,
    'version', s.version, 'expires_at', s.expires_at, 'needs_refresh', s.access_expires_at <= clock_timestamp() + interval '30 seconds')
    from doksana_auth.sessions s join doksana_auth.accounts a on a.user_id = s.user_id
    join doksana_game.guests g on g.id = a.player_id where s.session_hash = p_hash and s.expires_at > clock_timestamp()), 'null'::jsonb);
end;
$$;

create function public.doksana_begin_refresh(p_hash text, p_version integer, p_lease uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare item doksana_auth.sessions; at_time timestamptz;
begin
  select * into item from doksana_auth.sessions where session_hash = p_hash for update;
  at_time := clock_timestamp();
  if not found or item.expires_at <= at_time then raise insufficient_privilege using message = 'Oturum sona erdi.'; end if;
  if p_lease is null or p_version is null or item.version <> p_version or item.refresh_until > at_time then return jsonb_build_object('acquired', false); end if;
  update doksana_auth.sessions set refresh_lease = p_lease, refresh_until = at_time + interval '15 seconds' where session_hash = p_hash;
  return jsonb_build_object('acquired', true);
end;
$$;

create function public.doksana_finish_refresh(p_hash text, p_lease uuid, p_user uuid,
  p_token_cipher text, p_access_expires timestamptz) returns void
language plpgsql security definer set search_path = '' as $$
declare item doksana_auth.sessions; at_time timestamptz;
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
    version = version + 1, refresh_lease = null, refresh_until = null where session_hash = p_hash;
end;
$$;

create function public.doksana_release_refresh(p_hash text, p_lease uuid) returns void
language plpgsql security definer set search_path = '' as $$
begin
  update doksana_auth.sessions set refresh_lease = null, refresh_until = null where session_hash = p_hash and refresh_lease = p_lease;
end;
$$;
create function public.doksana_drop_session(p_hash text, p_lease uuid) returns void
language plpgsql security definer set search_path = '' as $$
begin
  delete from doksana_auth.sessions where session_hash = p_hash and (p_lease is null or refresh_lease = p_lease);
end;
$$;

revoke all on function public.doksana_purge_auth(), public.doksana_begin_oauth(text,text,text,text,text,text),
  public.doksana_consume_oauth(text,text), public.doksana_complete_login(text,text,uuid,text,text,timestamptz),
  public.doksana_get_session(text), public.doksana_begin_refresh(text,integer,uuid),
  public.doksana_finish_refresh(text,uuid,uuid,text,timestamptz), public.doksana_release_refresh(text,uuid),
  public.doksana_drop_session(text,uuid) from public, anon, authenticated;
grant execute on function public.doksana_purge_auth(), public.doksana_begin_oauth(text,text,text,text,text,text),
  public.doksana_consume_oauth(text,text), public.doksana_complete_login(text,text,uuid,text,text,timestamptz),
  public.doksana_get_session(text), public.doksana_begin_refresh(text,integer,uuid),
  public.doksana_finish_refresh(text,uuid,uuid,text,timestamptz), public.doksana_release_refresh(text,uuid),
  public.doksana_drop_session(text,uuid) to service_role;
commit;
