begin;

alter table doksana_auth.oauth_attempts drop constraint oauth_attempts_return_path_check;
alter table doksana_auth.oauth_attempts add constraint oauth_attempts_return_path_check
  check (return_path in ('/', '/hesap', '/arsiv'));

create function public.doksana_archive_preview(p_before date) returns jsonb
language plpgsql stable security definer set search_path = '' as $$
declare
  today date;
  publication doksana_game.daily_publications;
  days jsonb := '[]';
  previous_day date;
  next_day date;
  count_days integer := 0;
  day_topics jsonb;
begin
  today := (clock_timestamp() at time zone 'Europe/Istanbul')::date;
  for publication in
    select * from doksana_game.daily_publications
    where status = 'published' and play_date < least(today, coalesce(p_before, today))
    order by play_date desc
    limit 21
  loop
    count_days := count_days + 1;
    if count_days = 21 then next_day := previous_day; exit; end if;
    select coalesce(jsonb_agg(t.topic order by t.first_position), '[]'::jsonb) into day_topics
    from (
      select btrim(q.topic) as topic, min(dq.position) as first_position
      from doksana_game.daily_questions dq
      join doksana_content.question_versions v on v.id = dq.question_version_id
      join doksana_content.questions q on q.key = v.question_key
      where dq.publication_id = publication.id and btrim(q.topic) <> ''
      group by btrim(q.topic)
      order by min(dq.position)
      limit 5
    ) t;
    days := days || jsonb_build_array(jsonb_build_object(
      'play_date', publication.play_date,
      'is_demo', publication.is_demo,
      'topics', day_topics
    ));
    previous_day := publication.play_date;
  end loop;
  return jsonb_build_object('days', days, 'next_before', next_day, 'server_now', clock_timestamp());
end;
$$;

create or replace function public.doksana_archive(p_hash text, p_before date) returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  player uuid;
  today date;
  publication doksana_game.daily_publications;
  official_key uuid;
  active_key uuid;
  days jsonb := '[]';
  previous_day date;
  next_day date;
  count_days integer := 0;
  day_topics jsonb;
begin
  player := doksana_game.require_account(p_hash);
  today := (clock_timestamp() at time zone 'Europe/Istanbul')::date;
  for publication in
    select * from doksana_game.daily_publications
    where status = 'published' and play_date < least(today, coalesce(p_before, today))
    order by play_date desc
    limit 21
  loop
    count_days := count_days + 1;
    if count_days = 21 then next_day := previous_day; exit; end if;
    select id into official_key from doksana_game.rounds
      where guest_id = player and publication_id = publication.id and mode = 'official';
    if official_key is not null then perform public.doksana_get_round(p_hash, official_key); end if;
    select r.id into active_key from doksana_game.rounds r
      where r.guest_id = player and r.publication_id = publication.id and r.mode = 'practice'
        and not exists (select 1 from doksana_game.practice_results result where result.round_id = r.id)
      order by r.created_at desc, r.id desc limit 1;
    if active_key is not null then
      perform public.doksana_get_round(p_hash, active_key);
      if exists (select 1 from doksana_game.practice_results where round_id = active_key) then active_key := null; end if;
    end if;
    select coalesce(jsonb_agg(t.topic order by t.first_position), '[]'::jsonb) into day_topics
    from (
      select btrim(q.topic) as topic, min(dq.position) as first_position
      from doksana_game.daily_questions dq
      join doksana_content.question_versions v on v.id = dq.question_version_id
      join doksana_content.questions q on q.key = v.question_key
      where dq.publication_id = publication.id and btrim(q.topic) <> ''
      group by btrim(q.topic)
      order by min(dq.position)
      limit 5
    ) t;
    days := days || jsonb_build_array(jsonb_build_object(
      'play_date', publication.play_date,
      'is_demo', publication.is_demo,
      'topics', day_topics,
      'official_result', (select jsonb_build_object('total_points', total_points, 'completed_at', completed_at) from doksana_game.official_results where round_id = official_key),
      'best_practice', (select jsonb_build_object('total_points', best_points, 'completed_at', best_completed_at) from doksana_game.archive_summaries where player_id = player and publication_id = publication.id),
      'last_practice', (select jsonb_build_object('total_points', last_points, 'completed_at', last_completed_at) from doksana_game.archive_summaries where player_id = player and publication_id = publication.id),
      'active_round_id', active_key
    ));
    previous_day := publication.play_date;
  end loop;
  return jsonb_build_object('days', days, 'next_before', next_day, 'server_now', clock_timestamp());
end;
$$;

revoke all on function public.doksana_archive_preview(date), public.doksana_archive(text, date) from public, anon, authenticated;
grant execute on function public.doksana_archive_preview(date), public.doksana_archive(text, date) to service_role;
notify pgrst, 'reload schema';
commit;
