begin;

create function doksana_game.daily_percentile(p_publication uuid, p_score smallint)
returns table(percentile integer, total_players integer)
language sql stable set search_path = '' as $$
  with stats as (
    select
      count(*)::integer as total_players,
      count(*) filter (where o.total_points < p_score)::integer as lower_count
    from doksana_game.official_results o
    join doksana_game.rounds r on r.id = o.round_id
    join doksana_game.daily_publications d on d.id = r.publication_id
    where r.publication_id = p_publication
      and r.mode = 'official'
      and d.status = 'published'
      and not d.is_demo
  )
  select
    case
      when stats.total_players >= 20
        then floor((stats.lower_count * 100.0) / stats.total_players)::integer
      else null
    end as percentile,
    stats.total_players
  from stats;
$$;

create function public.doksana_round_percentile(p_hash text, p_round uuid) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  item record;
  stats record;
begin
  if p_hash is null or p_round is null then
    raise insufficient_privilege using message = 'Tur bulunamadı.';
  end if;

  select
    r.mode,
    r.publication_id,
    p.play_date,
    p.is_demo,
    c.round_id as completed_id,
    c.total_points
  into item
  from doksana_game.rounds r
  join doksana_game.guests g on g.id = r.guest_id
  join doksana_game.daily_publications p on p.id = r.publication_id
  left join doksana_game.completed_results c on c.round_id = r.id
  where r.id = p_round
    and g.session_hash = p_hash
    and (
      r.mode = 'official'
      or (r.mode = 'practice' and exists (
        select 1 from doksana_auth.accounts a where a.player_id = r.guest_id
      ))
    );

  if not found then
    raise insufficient_privilege using message = 'Tur bulunamadı.';
  end if;

  if item.is_demo then
    return jsonb_build_object(
      'available', false,
      'reason', 'demo',
      'mode', item.mode,
      'play_date', item.play_date
    );
  end if;

  if item.completed_id is null then
    return jsonb_build_object(
      'available', false,
      'reason', 'not_completed',
      'mode', item.mode,
      'play_date', item.play_date
    );
  end if;

  select * into stats from doksana_game.daily_percentile(item.publication_id, item.total_points);

  if stats.percentile is null then
    return jsonb_build_object(
      'available', false,
      'reason', 'insufficient_sample',
      'mode', item.mode,
      'play_date', item.play_date,
      'min_players', 20
    );
  end if;

  return jsonb_build_object(
    'available', true,
    'mode', item.mode,
    'play_date', item.play_date,
    'percentile', stats.percentile,
    'total_players', stats.total_players
  );
end;
$$;

create or replace function public.doksana_my_rank(p_hash text, p_day date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  player uuid;
  context jsonb;
  item record;
  stats record;
  result jsonb;
begin
  player := doksana_game.require_account(p_hash);
  context := doksana_game.leaderboard_context(p_day);
  if not (context->>'available')::boolean then
    return jsonb_build_object('eligible', false, 'reason', context->'reason', 'play_date', context->'play_date');
  end if;
  if not (context->>'ready')::boolean then
    return jsonb_build_object('eligible', false, 'reason', 'updating', 'play_date', context->'play_date');
  end if;
  if not exists(select 1 from doksana_auth.profiles where player_id = player) then
    return jsonb_build_object('eligible', false, 'reason', 'nickname', 'play_date', context->'play_date');
  end if;
  select * into item from doksana_game.ranked_players((context->>'publication_id')::uuid) where player_id = player;
  if not found then
    return jsonb_build_object('eligible', false, 'reason', 'not_finished', 'play_date', context->'play_date');
  end if;
  result := jsonb_build_object(
    'eligible', true,
    'play_date', context->'play_date',
    'rank', item.rank,
    'nickname', item.nickname,
    'total_points', item.total_points
  );
  select * into stats from doksana_game.daily_percentile((context->>'publication_id')::uuid, item.total_points);
  if stats.percentile is not null then
    result := result || jsonb_build_object('percentile', stats.percentile, 'population_size', stats.total_players);
  end if;
  return result;
end;
$$;

revoke all on function doksana_game.daily_percentile(uuid, smallint) from public, anon, authenticated, service_role;
revoke all on function public.doksana_round_percentile(text, uuid), public.doksana_my_rank(text, date) from public, anon, authenticated;
grant execute on function public.doksana_round_percentile(text, uuid), public.doksana_my_rank(text, date) to service_role;
notify pgrst, 'reload schema';
commit;
