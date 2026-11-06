begin;
create schema doksana_ops;
revoke all on schema doksana_ops from public,anon,authenticated,service_role;
create table doksana_ops.runs (
  id bigint generated always as identity primary key,
  task text not null,
  processed integer not null,
  remaining boolean not null,
  counts jsonb not null,
  completed_at timestamptz not null default clock_timestamp()
);
create index on doksana_ops.runs(completed_at);
alter table doksana_ops.runs enable row level security;
revoke all on doksana_ops.runs from public,anon,authenticated,service_role;
create index on doksana_game.rounds(closes_at,id) where mode='official';

create function public.doksana_maintenance(p_task text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare item record; processed integer:=0; pending boolean:=false; counts jsonb:='{}';
  n integer; at_time timestamptz:=clock_timestamp();
begin
  -- Çakışan cron/manuel tekrar aynı işi iki kere yürütmez; sonraki turdan sürer.
  if not pg_try_advisory_xact_lock(hashtextextended('maintenance:'||p_task,4193)) then
    return jsonb_build_object('task',p_task,'processed',0,'remaining',true,'counts','{}'::jsonb,'busy',true);
  end if;
  case p_task
  when 'retention' then
    with expired as(select round_id,request_id from doksana_game.submissions where expires_at<=at_time order by expires_at limit 1000)
      delete from doksana_game.submissions s using expired e where s.round_id=e.round_id and s.request_id=e.request_id;
    get diagnostics n=row_count;processed:=processed+n;counts:=counts||jsonb_build_object('submissions',n);
    with expired as(select id from doksana_admin.audit where created_at<=at_time-interval '14 days' order by created_at limit 1000)
      delete from doksana_admin.audit a using expired e where a.id=e.id;
    get diagnostics n=row_count;processed:=processed+n;counts:=counts||jsonb_build_object('audit',n);
    n:=public.doksana_purge_auth();processed:=processed+n;counts:=counts||jsonb_build_object('auth',n);
    with expired as(select id from doksana_ops.runs where completed_at<=at_time-interval '14 days' order by completed_at limit 1000)
      delete from doksana_ops.runs r using expired e where r.id=e.id;
    get diagnostics n=row_count;processed:=processed+n;counts:=counts||jsonb_build_object('runs',n);
    pending:=exists(select 1 from doksana_game.submissions where expires_at<=at_time)
      or exists(select 1 from doksana_admin.audit where created_at<=at_time-interval '14 days')
      or exists(select 1 from doksana_auth.oauth_attempts where expires_at<=at_time)
      or exists(select 1 from doksana_auth.sessions where expires_at<=at_time)
      or exists(select 1 from doksana_ops.runs where completed_at<=at_time-interval '14 days');
  when 'close_official' then
    for item in select r.id,g.session_hash from doksana_game.rounds r join doksana_game.guests g on g.id=r.guest_id
      where r.mode='official' and r.closes_at<=at_time and not exists(select 1 from doksana_game.official_results o where o.round_id=r.id)
      order by r.closes_at,r.id limit 100 for update of r skip locked loop
      perform doksana_game.lock_owned(item.session_hash,item.id);
      perform doksana_game.reconcile_round(item.id,clock_timestamp());
      processed:=processed+1;
    end loop;
    pending:=exists(select 1 from doksana_game.rounds r where r.mode='official' and r.closes_at<=at_time
      and not exists(select 1 from doksana_game.official_results o where o.round_id=r.id));
  else raise invalid_parameter_value using message='Bakım görevi geçersiz.';
  end case;
  insert into doksana_ops.runs(task,processed,remaining,counts)values(p_task,processed,pending,counts);
  return jsonb_build_object('task',p_task,'processed',processed,'remaining',pending,'counts',counts,'busy',false);
end;
$$;
revoke all on function public.doksana_maintenance(text) from public,anon,authenticated;
grant execute on function public.doksana_maintenance(text) to service_role;
revoke all on all functions in schema doksana_ops from public,anon,authenticated,service_role;
alter default privileges in schema doksana_ops revoke execute on functions from public;
notify pgrst,'reload schema';
commit;
