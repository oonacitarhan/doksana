begin;
create schema doksana_auth;
revoke all on schema doksana_auth from public;
create table doksana_auth.accounts (
  user_id uuid primary key,
  player_id uuid not null unique references doksana_game.guests(id) on delete cascade,
  created_at timestamptz not null default clock_timestamp()
);
alter table doksana_auth.accounts enable row level security;
revoke all on doksana_auth.accounts from public, anon, authenticated, service_role;
alter table doksana_game.rounds add column claimed_from_guest_id uuid
  references doksana_game.guests(id) on delete set null;
create index on doksana_game.rounds(claimed_from_guest_id);

-- p_user yalnız backend'in doğruladığı Supabase Google kullanıcısından gelir.
create function public.doksana_link_account(p_user uuid, p_guest_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare account doksana_auth.accounts; source_guest uuid; source_round doksana_game.rounds;
  owner_hash text; claim text := 'none'; existing uuid;
begin
  if p_user is null then raise sqlstate 'PT400' using message = 'Hesap kimliği gerekli.'; end if;
  -- İlk iki cihazın hesap oluşturması da aynı kilitten geçer; çakışma yalnız sıraya sokar.
  perform pg_advisory_xact_lock(hashtextextended(p_user::text, 4191));
  select * into account from doksana_auth.accounts where user_id = p_user for update;
  if not found then
    insert into doksana_game.guests(session_hash)
      values (encode(sha256(convert_to(gen_random_uuid()::text || gen_random_uuid()::text, 'UTF8')), 'hex'))
      returning id into account.player_id;
    account.user_id := p_user;
    insert into doksana_auth.accounts(user_id, player_id) values (p_user, account.player_id);
  end if;
  select session_hash into owner_hash from doksana_game.guests where id = account.player_id;
  if p_round is not null then
    select id into source_guest from doksana_game.guests where session_hash = p_guest_hash;
    if source_guest is null or exists (select 1 from doksana_auth.accounts where player_id = source_guest) then
      raise insufficient_privilege using message = 'Tur bulunamadı.';
    end if;
    -- Oyun işlemleriyle aynı sıra: oyuncu satırları → tur → sorular.
    perform 1 from doksana_game.guests where id in (source_guest, account.player_id) order by id for update;
    select * into source_round from doksana_game.rounds where id = p_round and mode = 'official'
      and (guest_id = source_guest or (guest_id = account.player_id and claimed_from_guest_id = source_guest)) for update;
    if not found then raise insufficient_privilege using message = 'Tur bulunamadı.'; end if;
    perform 1 from doksana_game.round_questions where round_id = p_round order by position for update;
    perform doksana_game.reconcile_round(p_round, clock_timestamp());
    if source_round.guest_id = account.player_id then claim := 'already_owned';
    else
      select id into existing from doksana_game.rounds where guest_id = account.player_id
        and publication_id = source_round.publication_id and mode = 'official';
      if existing is not null then claim := 'account_kept';
      else
        update doksana_game.rounds set guest_id = account.player_id, claimed_from_guest_id = source_guest,
          revision = revision + 1 where id = p_round;
        claim := 'claimed';
      end if;
    end if;
  end if;
  return jsonb_build_object('user_id', p_user, 'owner_hash', owner_hash, 'claim', claim);
end;
$$;
revoke all on function public.doksana_link_account(uuid, text, uuid) from public, anon, authenticated;
grant execute on function public.doksana_link_account(uuid, text, uuid) to service_role;
commit;
