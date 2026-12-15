begin;
drop function doksana_game.ranked_players(uuid);
create function doksana_game.ranked_players(p_publication uuid)
returns table(player_id uuid,rank bigint,nickname text,nickname_key text,total_points smallint,doksana_goals smallint)
language sql stable set search_path='' as $$
  select r.guest_id,
    rank() over(order by o.total_points desc),
    p.display_name,
    p.nickname_key,
    o.total_points,
    coalesce((
      select count(*)::smallint
      from doksana_game.round_questions q
      where q.round_id=r.id and q.status='goal' and q.points=100
    ),0::smallint)
    from doksana_game.official_results o join doksana_game.rounds r on r.id=o.round_id
    join doksana_auth.accounts a on a.player_id=r.guest_id join doksana_auth.profiles p on p.player_id=a.player_id
    join doksana_game.daily_publications d on d.id=r.publication_id
    where r.publication_id=p_publication and r.mode='official' and d.status='published' and not d.is_demo;
$$;
create or replace function public.doksana_leaderboard(p_day date) returns jsonb
language plpgsql security definer set search_path='' as $$
declare context jsonb; base jsonb;
begin
  context:=doksana_game.leaderboard_context(p_day);
  base:=jsonb_build_object('available',context->'available','play_date',context->'play_date','server_now',context->'server_now');
  if not (context->>'available')::boolean then return base||jsonb_build_object('reason',context->'reason'); end if;
  if not (context->>'ready')::boolean then return base||jsonb_build_object('ready',false); end if;
  return base||jsonb_build_object('ready',true,
    'total_players',(select count(*) from doksana_game.ranked_players((context->>'publication_id')::uuid)),
    'entries',coalesce((select jsonb_agg(jsonb_build_object('rank',rank,'nickname',nickname,'total_points',total_points,'doksana_goals',doksana_goals) order by total_points desc,nickname_key collate "C")
      from (select * from doksana_game.ranked_players((context->>'publication_id')::uuid) order by total_points desc,nickname_key collate "C" limit 50) ranked),'[]'::jsonb));
end;
$$;
create or replace function public.doksana_my_rank(p_hash text,p_day date) returns jsonb
language plpgsql security definer set search_path='' as $$
declare player uuid; context jsonb; item record;
begin
  player:=doksana_game.require_account(p_hash);
  context:=doksana_game.leaderboard_context(p_day);
  if not (context->>'available')::boolean then return jsonb_build_object('eligible',false,'reason',context->>'reason','play_date',context->>'play_date'); end if;
  if not (context->>'ready')::boolean then return jsonb_build_object('eligible',false,'reason','updating','play_date',context->>'play_date'); end if;
  if not exists(select 1 from doksana_auth.profiles where player_id=player) then
    return jsonb_build_object('eligible',false,'reason','nickname','play_date',context->>'play_date');
  end if;
  select * into item from doksana_game.ranked_players((context->>'publication_id')::uuid) where player_id=player;
  if not found then return jsonb_build_object('eligible',false,'reason','not_finished','play_date',context->>'play_date'); end if;
  return jsonb_build_object('eligible',true,'play_date',context->>'play_date','rank',item.rank,'nickname',item.nickname,'total_points',item.total_points,'doksana_goals',item.doksana_goals);
end;
$$;
revoke all on function doksana_game.ranked_players(uuid) from public,anon,authenticated,service_role;
revoke all on function public.doksana_leaderboard(date),public.doksana_my_rank(text,date) from public,anon,authenticated;
grant execute on function public.doksana_leaderboard(date),public.doksana_my_rank(text,date) to service_role;
notify pgrst,'reload schema';
commit;
