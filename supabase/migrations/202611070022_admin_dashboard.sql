begin;
create index accounts_created_at on doksana_auth.accounts(created_at);

-- Yalnız toplulaştırılmış ölçümler. Okuma tur kapatmaz, süre/puan veya sahiplik değiştirmez.
create function public.doksana_admin_dashboard(p_hash text,p_day date default null) returns jsonb
language plpgsql security definer set search_path='' as $$
declare at_time timestamptz; today date; selected_day date; day_start timestamptz; day_end timestamptz;
begin
  perform doksana_admin.require_admin(p_hash);
  at_time:=clock_timestamp();
  today:=(at_time at time zone 'Europe/Istanbul')::date;
  selected_day:=coalesce(p_day,today);
  if selected_day>today or selected_day<date '0001-01-01' then
    raise sqlstate 'PT400' using message='Tarih bugünden sonra veya geçersiz olamaz.';
  end if;
  day_start:=selected_day::timestamp at time zone 'Europe/Istanbul';
  day_end:=(selected_day+1)::timestamp at time zone 'Europe/Istanbul';

  return (
    with real_rounds as materialized (
      select r.id,r.guest_id,r.mode,r.publication_id,r.created_at,r.closes_at,p.play_date,
        exists(select 1 from doksana_auth.accounts a where a.player_id=r.guest_id) as registered
      from doksana_game.rounds r join doksana_game.daily_publications p on p.id=r.publication_id
      where r.mode in ('official','practice') and p.status='published' and not p.is_demo
    ), observed_questions as materialized (
      select q.*,case when q.status='goal' then 'goal'
        when q.status='expired' or at_time>=r.closes_at or at_time>=q.deadline then 'expired'
        else q.status end as observed_status
      from doksana_game.round_questions q join real_rounds r on r.id=q.round_id
    ), question_stats as (
        select q.round_id,min(q.started_at) as first_started,
          count(*)=5 and bool_and(q.observed_status in ('goal','expired')) as completed,
          coalesce(sum(q.points),0) as points,
          coalesce(bool_or((q.started_at>=day_start and q.started_at<day_end)
            or (q.finalized_at>=day_start and q.finalized_at<day_end)),false) as active_on_day
        from observed_questions q group by q.round_id
    ), round_stats as materialized (
      select r.*,s.first_started,coalesce(s.completed,false) as completed,
        coalesce(s.points,0) as points,coalesce(s.active_on_day,false) as active_on_day
      from real_rounds r left join question_stats s on s.round_id=r.id
    ), daily_official as materialized (
      select * from round_stats where mode='official' and play_date=selected_day
    ), daily_players as (
      select guest_id,bool_or(registered) as registered from round_stats
      where (mode='official' and play_date=selected_day)
        or (mode='practice' and ((created_at>=day_start and created_at<day_end) or active_on_day))
      group by guest_id
    ), finished as materialized (
      select * from daily_official where first_started is not null and completed
    )
    select jsonb_build_object(
      'checked_at',at_time,'today',today,'play_date',selected_day,
      'totals',jsonb_build_object(
        'registered_users',(select count(*) from doksana_auth.accounts),
        'guest_players',(select count(distinct guest_id) from real_rounds where not registered),
        'games_started',(select count(*) from round_stats where first_started is not null),
        'official_started',(select count(*) from round_stats where mode='official' and first_started is not null),
        'practice_started',(select count(*) from round_stats where mode='practice' and first_started is not null)),
      'daily',jsonb_build_object(
        'registered_players',(select count(*) from daily_players where registered),
        'guest_players',(select count(*) from daily_players where not registered),
        'new_registrations',(select count(*) from doksana_auth.accounts where created_at>=day_start and created_at<day_end),
        'opened',(select count(*) from daily_official),
        'started',(select count(*) from daily_official where first_started is not null),
        'completed',(select count(*) from finished),
        'in_progress',(select count(*) from daily_official where first_started is not null and not completed),
        'practice_started',(select count(*) from round_stats where mode='practice' and first_started>=day_start and first_started<day_end)),
      'scores',(select jsonb_build_object('total',coalesce(sum(points),0),'average',round(avg(points),2),
        'minimum',min(points),'maximum',max(points)) from finished),
      'distribution',(select jsonb_agg(jsonb_build_object('label',b.label,'count',
        (select count(*) from finished f where f.points between b.low and b.high)) order by b.low)
        from (values(0,0,'0'),(1,100,'1–100'),(101,200,'101–200'),(201,300,'201–300'),(301,400,'301–400'),(401,500,'401–500')) b(low,high,label)),
      'questions',coalesce((select jsonb_agg(jsonb_build_object('position',d.position,'prompt',v.prompt,
          'started',s.started,'finalized',s.finalized,'goals',s.goals,'points',s.points,'average',s.average) order by d.position)
        from doksana_game.daily_publications p join doksana_game.daily_questions d on d.publication_id=p.id
        join doksana_content.question_versions v on v.id=d.question_version_id
        cross join lateral (
          select count(*) filter(where q.started_at is not null) as started,
            count(*) filter(where q.observed_status in ('goal','expired')) as finalized,
            count(*) filter(where q.observed_status='goal') as goals,
            coalesce(sum(q.points),0) as points,
            round(avg(q.points) filter(where q.observed_status in ('goal','expired')),2) as average
          from observed_questions q join daily_official r on r.id=q.round_id
          where r.first_started is not null and q.position=d.position
        ) s
        where p.play_date=selected_day and p.status='published' and not p.is_demo),'[]'::jsonb)
    )
  );
end;
$$;
revoke all on function public.doksana_admin_dashboard(text,date) from public,anon,authenticated;
grant execute on function public.doksana_admin_dashboard(text,date) to service_role;
notify pgrst,'reload schema';
commit;
