begin;
alter table doksana_ops.rate_buckets drop constraint rate_buckets_scope_check;
alter table doksana_ops.rate_buckets add constraint rate_buckets_scope_check check(scope in ('network','login','play','account','admin','beta'));
create or replace function public.doksana_rate_check(p_bucket text,p_scope text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare item doksana_ops.rate_buckets; cap integer; duration interval; at_time timestamptz;
begin
  if p_bucket is null or p_bucket!~'^[a-f0-9]{64}$' then raise invalid_parameter_value; end if;
  cap:=case p_scope when 'beta' then 10 when 'network' then 6000 when 'login' then 300 when 'play' then 600 when 'account' then 240 when 'admin' then 240 end;
  if cap is null then raise invalid_parameter_value; end if;
  duration:=case when p_scope in ('login','beta') then interval '15 minutes' else interval '1 minute' end;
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
commit;
