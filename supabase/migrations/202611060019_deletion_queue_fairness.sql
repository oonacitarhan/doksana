begin;
-- Yeni işler önce; yeniden denenen işler son lease zamanına göre döner, ilk beş iş kuyruğu kilitlemez.
create or replace function public.doksana_claim_deletions(p_lease uuid) returns jsonb
language plpgsql security definer set search_path='' as $$
declare result jsonb;
begin
  if p_lease is null then raise invalid_parameter_value; end if;
  with picked as(select job from doksana_auth.deletions where lease_until is null or lease_until<=clock_timestamp()
    order by (lease is not null),lease_until nulls first,requested_at limit 5 for update skip locked),
  claimed as(update doksana_auth.deletions d set lease=p_lease,lease_until=clock_timestamp()+interval '2 minutes'
    from picked p where d.job=p.job returning d.job,d.user_id)
  select coalesce(jsonb_agg(jsonb_build_object('job',job,'user_id',user_id)),'[]'::jsonb)into result from claimed;
  return result;
end;
$$;
commit;
