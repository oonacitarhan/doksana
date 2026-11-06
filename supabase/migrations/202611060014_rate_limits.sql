begin;
create table doksana_ops.rate_buckets (
  bucket text not null check(bucket ~ '^[a-f0-9]{64}$'),
  scope text not null check(scope in ('network','login','play','account','admin')),
  count integer not null check(count>0),
  window_start timestamptz not null,
  expires_at timestamptz not null,
  primary key(bucket,scope)
);
create index on doksana_ops.rate_buckets(expires_at);
alter table doksana_ops.rate_buckets enable row level security;
revoke all on doksana_ops.rate_buckets from public,anon,authenticated,service_role;
create function public.doksana_rate_check(p_bucket text,p_scope text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare item doksana_ops.rate_buckets; cap integer; duration interval; at_time timestamptz;
begin
  if p_bucket is null or p_bucket!~'^[a-f0-9]{64}$' then raise invalid_parameter_value; end if;
  cap:=case p_scope when 'network' then 6000 when 'login' then 300 when 'play' then 600 when 'account' then 240 when 'admin' then 240 end;
  if cap is null then raise invalid_parameter_value; end if;
  duration:=case when p_scope='login' then interval '15 minutes' else interval '1 minute' end;
  perform pg_advisory_xact_lock(hashtextextended(p_bucket||':'||p_scope,4194));
  select * into item from doksana_ops.rate_buckets where bucket=p_bucket and scope=p_scope for update;
  if not found then
    at_time:=clock_timestamp();
    insert into doksana_ops.rate_buckets(bucket,scope,count,window_start,expires_at)values(p_bucket,p_scope,1,at_time,at_time+duration);
    return jsonb_build_object('allowed',true,'retry_after',0);
  end if;
  -- Pencere başlangıcı/kota kilitten sonraki sunucu saatine göre belirlenir.
  at_time:=clock_timestamp();
  if item.expires_at<=at_time then
    update doksana_ops.rate_buckets set count=1,window_start=at_time,expires_at=at_time+duration where bucket=p_bucket and scope=p_scope;
  elsif item.count<cap then
    update doksana_ops.rate_buckets set count=count+1 where bucket=p_bucket and scope=p_scope;
  else
    return jsonb_build_object('allowed',false,'retry_after',greatest(1,ceil(extract(epoch from(item.expires_at-at_time)))::integer));
  end if;
  return jsonb_build_object('allowed',true,'retry_after',0);
end;
$$;
create function public.doksana_rate_maintenance(p_task text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare n integer; pending boolean;
begin
  if p_task is distinct from 'rates' then raise invalid_parameter_value; end if;
  with expired as(select bucket,scope from doksana_ops.rate_buckets where expires_at<=clock_timestamp() order by expires_at limit 1000 for update skip locked)
    delete from doksana_ops.rate_buckets r using expired e where r.bucket=e.bucket and r.scope=e.scope;
  get diagnostics n=row_count;
  pending:=exists(select 1 from doksana_ops.rate_buckets where expires_at<=clock_timestamp());
  insert into doksana_ops.runs(task,processed,remaining,counts)values('rates',n,pending,jsonb_build_object('rate_buckets',n));
  return jsonb_build_object('task','rates','processed',n,'remaining',pending,'busy',false,'counts',jsonb_build_object('rate_buckets',n));
end;
$$;
revoke all on function public.doksana_rate_check(text,text),public.doksana_rate_maintenance(text) from public,anon,authenticated;
grant execute on function public.doksana_rate_check(text,text),public.doksana_rate_maintenance(text) to service_role;
notify pgrst,'reload schema';
commit;
