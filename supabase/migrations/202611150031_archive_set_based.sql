begin;

-- Arşiv sayfasını gün başına snapshot kurmadan tek küme sorgusuyla oluşturur;
-- yalnız bitmemiş resmî turları ve süresi dolmuş ya da açık sorusu kalmamış
-- en son antrenman turlarını deterministik id sırasıyla kilitleyip kesinleştirir.
create or replace function public.doksana_archive(p_hash text, p_before date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  player uuid;
  today date;
  at_time timestamptz;
  page_ids uuid[];
  latest_practice_ids uuid[];
  next_day date;
  candidate_id uuid;
  days jsonb;
begin
  player := doksana_game.require_account(p_hash);
  today := (clock_timestamp() at time zone 'Europe/Istanbul')::date;

  with fetched as (
    select id, play_date, row_number() over (order by play_date desc) as rn
    from doksana_game.daily_publications
    where status = 'published'
      and play_date < least(today, coalesce(p_before, today))
    order by play_date desc
    limit 21
  )
  select
    coalesce(array_agg(id order by play_date desc) filter (where rn <= 20), '{}'::uuid[]),
    case when count(*) = 21 then min(play_date) filter (where rn <= 20) end
  into page_ids, next_day
  from fetched;

  if coalesce(array_length(page_ids, 1), 0) = 0 then
    return jsonb_build_object('days', '[]'::jsonb, 'next_before', null, 'server_now', clock_timestamp());
  end if;

  select coalesce(array_agg(r.id), '{}'::uuid[])
  into latest_practice_ids
  from (
    select distinct on (r.publication_id) r.id
    from doksana_game.rounds r
    where r.guest_id = player
      and r.mode = 'practice'
      and r.publication_id = any(page_ids)
      and not exists (select 1 from doksana_game.practice_results pr where pr.round_id = r.id)
    order by r.publication_id, r.created_at desc, r.id desc
  ) r;

  at_time := clock_timestamp();
  for candidate_id in
    select id from (
      select r.id
      from doksana_game.rounds r
      where r.guest_id = player
        and r.mode = 'official'
        and r.publication_id = any(page_ids)
        and not exists (select 1 from doksana_game.official_results o where o.round_id = r.id)
      union all
      select r.id
      from doksana_game.rounds r
      where r.id = any(latest_practice_ids)
        and (
          exists (
            select 1 from doksana_game.round_questions q
            where q.round_id = r.id and q.status = 'active' and q.deadline <= at_time
          )
          or not exists (
            select 1 from doksana_game.round_questions q
            where q.round_id = r.id and q.status in ('ready', 'active')
          )
        )
    ) candidates
    order by id
  loop
    perform doksana_game.lock_owned(p_hash, candidate_id);
    perform doksana_game.reconcile_round(candidate_id, clock_timestamp());
  end loop;

  select coalesce(jsonb_agg(jsonb_build_object(
    'play_date', p.play_date,
    'is_demo', p.is_demo,
    'official_result', case when o.round_id is not null then
      jsonb_build_object('total_points', o.total_points, 'completed_at', o.completed_at) end,
    'best_practice', case when s.publication_id is not null then
      jsonb_build_object('total_points', s.best_points, 'completed_at', s.best_completed_at) end,
    'last_practice', case when s.publication_id is not null then
      jsonb_build_object('total_points', s.last_points, 'completed_at', s.last_completed_at) end,
    'active_round_id', case when lp.id is not null and pr.round_id is null then lp.id end
  ) order by p.play_date desc), '[]'::jsonb)
  into days
  from doksana_game.daily_publications p
  left join doksana_game.rounds off_r
    on off_r.guest_id = player and off_r.publication_id = p.id and off_r.mode = 'official'
  left join doksana_game.official_results o
    on o.round_id = off_r.id
  left join doksana_game.archive_summaries s
    on s.player_id = player and s.publication_id = p.id
  left join doksana_game.rounds lp
    on lp.publication_id = p.id and lp.id = any(latest_practice_ids)
  left join doksana_game.practice_results pr
    on pr.round_id = lp.id
  where p.id = any(page_ids);

  return jsonb_build_object('days', days, 'next_before', next_day, 'server_now', clock_timestamp());
end;
$$;

revoke all on function public.doksana_archive(text, date) from public, anon, authenticated;
grant execute on function public.doksana_archive(text, date) to service_role;
notify pgrst, 'reload schema';

commit;
