begin;

-- Resmî tur puanı doksana_game.rounds üzerinde özetlenir; kısmi indekslerle
-- kapanış taramaları ve sıralama sorguları tüm gün sıralaması olmadan çalışır.
alter table doksana_game.rounds
  add column official_points smallint
  check (official_points between 0 and 500 and official_points % 20 = 0);

update doksana_game.rounds r
  set official_points = o.total_points
  from doksana_game.official_results o
  where o.round_id = r.id and r.official_points is distinct from o.total_points;

create function doksana_game.sync_official_points() returns trigger
language plpgsql set search_path = '' as $$
begin
  update doksana_game.rounds set official_points = new.total_points where id = new.round_id;
  return null;
end;
$$;

create trigger sync_official_points after insert on doksana_game.official_results
  for each row execute function doksana_game.sync_official_points();

create index rounds_official_unfinalized_idx
  on doksana_game.rounds (publication_id, id)
  where mode = 'official' and official_points is null;

create index rounds_official_score_idx
  on doksana_game.rounds (publication_id, official_points desc, guest_id)
  where mode = 'official' and official_points is not null;

create or replace function doksana_game.leaderboard_context(p_day date) returns jsonb
language plpgsql set search_path = '' as $$
declare day date := coalesce(p_day, (clock_timestamp() at time zone 'Europe/Istanbul')::date);
  publication doksana_game.daily_publications; item record; ready boolean := true;
begin
  if day > (clock_timestamp() at time zone 'Europe/Istanbul')::date then
    raise insufficient_privilege using message = 'Gelecek günün sıralaması kapalıdır.';
  end if;
  select * into publication from doksana_game.daily_publications where play_date = day and status = 'published';
  if not found or publication.is_demo then
    return jsonb_build_object('available', false, 'reason', case when publication.is_demo then 'demo' else 'unpublished' end,
      'play_date', day, 'server_now', clock_timestamp());
  end if;
  if clock_timestamp() >= publication.closes_at then
    for item in select r.id, g.session_hash from doksana_game.rounds r
      join doksana_game.guests g on g.id = r.guest_id join doksana_auth.accounts a on a.player_id = g.id
      where r.publication_id = publication.id and r.mode = 'official' and r.official_points is null
      order by r.id limit 100 for update of r skip locked loop
      perform doksana_game.lock_owned(item.session_hash, item.id);
      perform doksana_game.reconcile_round(item.id, clock_timestamp());
    end loop;
    ready := not exists(select 1 from doksana_game.rounds r join doksana_auth.accounts a on a.player_id = r.guest_id
      where r.publication_id = publication.id and r.mode = 'official' and r.official_points is null);
  end if;
  return jsonb_build_object('available', true, 'ready', ready, 'publication_id', publication.id, 'play_date', day, 'server_now', clock_timestamp());
end;
$$;

create or replace function public.doksana_leaderboard(p_day date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare context jsonb; base jsonb; pub_id uuid;
begin
  context := doksana_game.leaderboard_context(p_day);
  base := jsonb_build_object('available', context->'available', 'play_date', context->'play_date', 'server_now', context->'server_now');
  if not (context->>'available')::boolean then return base || jsonb_build_object('reason', context->'reason'); end if;
  if not (context->>'ready')::boolean then return base || jsonb_build_object('ready', false); end if;
  pub_id := (context->>'publication_id')::uuid;
  return base || jsonb_build_object('ready', true,
    'total_players', (select count(*) from doksana_game.rounds r
      join doksana_auth.profiles p on p.player_id = r.guest_id
      where r.publication_id = pub_id and r.mode = 'official' and r.official_points is not null),
    'entries', coalesce((select jsonb_agg(jsonb_build_object('rank', rank, 'nickname', nickname, 'total_points', total_points)
      order by total_points desc, nickname_key collate "C")
      from (
        select rank() over (order by top.total_points desc) as rank,
          top.nickname, top.nickname_key, top.total_points
        from (
          select p.display_name as nickname, p.nickname_key, r.official_points as total_points
          from doksana_game.rounds r
          join doksana_auth.profiles p on p.player_id = r.guest_id
          where r.publication_id = pub_id and r.mode = 'official' and r.official_points is not null
          order by r.official_points desc, p.nickname_key collate "C"
          limit 50
        ) top
      ) ranked), '[]'::jsonb));
end;
$$;

create or replace function public.doksana_my_rank(p_hash text, p_day date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare player uuid; context jsonb; pub_id uuid; nickname text; my_points smallint; my_rank bigint;
begin
  player := doksana_game.require_account(p_hash);
  context := doksana_game.leaderboard_context(p_day);
  if not (context->>'available')::boolean then return jsonb_build_object('eligible', false, 'reason', context->>'reason', 'play_date', context->>'play_date'); end if;
  if not (context->>'ready')::boolean then return jsonb_build_object('eligible', false, 'reason', 'updating', 'play_date', context->>'play_date'); end if;
  select p.display_name into nickname from doksana_auth.profiles p where p.player_id = player;
  if not found then
    return jsonb_build_object('eligible', false, 'reason', 'nickname', 'play_date', context->>'play_date');
  end if;
  pub_id := (context->>'publication_id')::uuid;
  select r.official_points into my_points
    from doksana_game.rounds r
    where r.guest_id = player and r.publication_id = pub_id and r.mode = 'official' and r.official_points is not null;
  if not found then
    return jsonb_build_object('eligible', false, 'reason', 'not_finished', 'play_date', context->>'play_date');
  end if;
  select 1 + count(*) into my_rank
    from doksana_game.rounds r
    join doksana_auth.profiles p on p.player_id = r.guest_id
    where r.publication_id = pub_id and r.mode = 'official'
      and r.official_points is not null and r.official_points > my_points;
  return jsonb_build_object('eligible', true, 'play_date', context->>'play_date',
    'rank', my_rank, 'nickname', nickname, 'total_points', my_points);
end;
$$;

revoke all on function doksana_game.sync_official_points() from public, anon, authenticated, service_role;
revoke all on function doksana_game.leaderboard_context(date) from public, anon, authenticated, service_role;
revoke all on function public.doksana_leaderboard(date), public.doksana_my_rank(text, date) from public, anon, authenticated;
grant execute on function public.doksana_leaderboard(date), public.doksana_my_rank(text, date) to service_role;
notify pgrst, 'reload schema';
commit;
