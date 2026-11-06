begin;
alter table doksana_game.guests add column last_seen_at timestamptz;
-- Eski veride son oyun etkinliğini kaybetme; toplu migration saatiyle gereksiz uzatma da yapma.
update doksana_game.guests g set last_seen_at=greatest(g.created_at,
  (select max(greatest(r.created_at,q.started_at,q.finalized_at)) from doksana_game.rounds r
    left join doksana_game.round_questions q on q.round_id=r.id where r.guest_id=g.id));
alter table doksana_game.guests alter column last_seen_at set not null,
  alter column last_seen_at set default clock_timestamp();
create index on doksana_game.guests(last_seen_at,id);
create function public.doksana_actor_check(p_hash text,p_scope text,p_bucket text) returns jsonb
language plpgsql security definer set search_path='' as $$
begin
  if p_hash is null or p_hash!~'^[a-f0-9]{64}$' or p_scope not in ('play','account','admin') or p_scope is null then raise invalid_parameter_value; end if;
  -- Kayıtlı oyuncunun etkinliği: temizleyiciyle aynı satır kilidi; saniyelik yazma yok.
  update doksana_game.guests set last_seen_at=clock_timestamp()
    where session_hash=p_hash and last_seen_at<clock_timestamp()-interval '1 minute';
  -- Null yalnız backend'in açık yerel prototipinde kullanılır. RPC tarayıcıya kapalıdır.
  if p_bucket is null then return jsonb_build_object('allowed',true,'retry_after',0); end if;
  return public.doksana_rate_check(p_bucket,p_scope);
end;
$$;
create function public.doksana_guest_maintenance(p_task text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare n integer; pending boolean;
begin
  if p_task is distinct from 'guests' then raise invalid_parameter_value; end if;
  with expired as (
    select g.id from doksana_game.guests g where g.last_seen_at<=clock_timestamp()-interval '30 days'
      and not exists(select 1 from doksana_auth.accounts a where a.player_id=g.id)
      order by g.last_seen_at,g.id limit 100 for update of g skip locked
  ) delete from doksana_game.guests g using expired e where g.id=e.id;
  get diagnostics n=row_count;
  pending:=exists(select 1 from doksana_game.guests g where g.last_seen_at<=clock_timestamp()-interval '30 days'
    and not exists(select 1 from doksana_auth.accounts a where a.player_id=g.id));
  insert into doksana_ops.runs(task,processed,remaining,counts)values('guests',n,pending,jsonb_build_object('guests',n));
  return jsonb_build_object('task','guests','processed',n,'remaining',pending,'busy',false,'counts',jsonb_build_object('guests',n));
end;
$$;
revoke all on function public.doksana_actor_check(text,text,text),public.doksana_guest_maintenance(text) from public,anon,authenticated;
grant execute on function public.doksana_actor_check(text,text,text),public.doksana_guest_maintenance(text) to service_role;
notify pgrst,'reload schema';
commit;
