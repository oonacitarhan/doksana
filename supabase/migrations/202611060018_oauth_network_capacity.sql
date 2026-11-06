begin;
-- Ortak ağda 100 normal girişe izin ver; ağın 300/15 dakika giriş+callback kotası da sürer.
create or replace function public.doksana_begin_oauth(p_state_hash text, p_browser_hash text, p_verifier_cipher text,
  p_rate_hash text, p_guest_hash text, p_return_path text) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz; selected_round uuid;
begin
  perform public.doksana_purge_auth();
  perform pg_advisory_xact_lock(hashtextextended(p_rate_hash, 4192));
  at_time := clock_timestamp();
  if (select count(*) from doksana_auth.oauth_attempts where rate_hash = p_rate_hash
    and created_at > at_time - interval '10 minutes') >= 150 then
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

commit;
