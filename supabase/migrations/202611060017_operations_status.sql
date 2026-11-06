begin;
create index on doksana_ops.runs(task,completed_at desc);
create function public.doksana_operations(p_hash text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare today date:=(clock_timestamp() at time zone 'Europe/Istanbul')::date;
begin
  perform doksana_admin.require_admin(p_hash);
  return jsonb_build_object(
    'checked_at',clock_timestamp(),
    'database_bytes',pg_database_size(current_database()),
    'expired_submissions',(select count(*)from(select 1 from doksana_game.submissions where expires_at<=clock_timestamp()limit 1001)s),
    'overdue_guests',(select count(*)from(select 1 from doksana_game.guests g where last_seen_at<=clock_timestamp()-interval '30 days'
      and not exists(select 1 from doksana_auth.accounts a where a.player_id=g.id)limit 1001)s),
    'pending_deletions',(select count(*)from(select 1 from doksana_auth.deletions limit 1001)s),
    'closed_rounds',(select count(*)from(select 1 from doksana_game.rounds r where mode='official'and closes_at<=clock_timestamp()
      and not exists(select 1 from doksana_game.official_results o where o.round_id=r.id)limit 1001)s),
    'missing_days',(select coalesce(jsonb_agg(today+n order by n),'[]'::jsonb)from generate_series(1,14)n
      where not exists(select 1 from doksana_game.daily_publications p where p.play_date=today+n and p.status='published'and not p.is_demo)),
    'tasks',(select jsonb_agg(jsonb_build_object('task',job.name,'completed_at',completed_at,'remaining',coalesce(remaining,false))order by job.name)
      from unnest(array['close_official','retention','rates','guests'])as job(name)
      left join lateral(select r.completed_at,r.remaining from doksana_ops.runs r where r.task=job.name order by r.completed_at desc limit 1)latest on true)
  );
end;
$$;
revoke all on function public.doksana_operations(text) from public,anon,authenticated;
grant execute on function public.doksana_operations(text) to service_role;
notify pgrst,'reload schema';
commit;
