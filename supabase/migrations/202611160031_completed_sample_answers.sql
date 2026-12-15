begin;

create or replace function doksana_game.snapshot(p_round uuid, at_time timestamptz)
returns jsonb language sql stable set search_path = '' as $$
  select jsonb_build_object('id', r.id, 'mode', r.mode, 'is_demo', p.is_demo,
    'publication_id', p.id, 'publication_revision', p.revision, 'scoring_version', p.scoring_version,
    'play_date', p.play_date, 'opens_at', p.opens_at, 'closes_at', r.closes_at, 'server_now', at_time,
    'status', case when result.round_id is null then 'in_progress' else 'completed' end,
    'completed_at', result.completed_at, 'total_points', coalesce(result.total_points,
      (select sum(points) from doksana_game.round_questions where round_id = r.id)), 'revision', r.revision,
    'questions', (select jsonb_agg(jsonb_build_object('position', q.position, 'status', q.status,
      'prompt', case when q.started_at is not null then v.prompt end,
      'scope_note', case when q.started_at is not null then v.scope_note end,
      'started_at', q.started_at, 'deadline', q.deadline, 'points', q.points, 'revision', q.revision,
      'answer', a.display_name, 'tier', a.rarity_tier, 'side', a.goal_side,
      'sample_answers', case when result.round_id is not null then coalesce(
        (select jsonb_agg(jsonb_build_object('display_name', s.display_name, 'tier', s.rarity_tier)
          order by s.rarity_tier asc, s.display_name asc, s.id asc)
        from (
          (select ans.id, ans.display_name, ans.rarity_tier
           from doksana_content.answers ans
           where ans.question_version_id = q.question_version_id and ans.rarity_tier in (1, 2)
           order by ans.rarity_tier asc, ans.display_name asc, ans.id asc
           limit 1)
          union all
          (select ans.id, ans.display_name, ans.rarity_tier
           from doksana_content.answers ans
           where ans.question_version_id = q.question_version_id and ans.rarity_tier in (4, 5)
           order by ans.rarity_tier desc, ans.display_name asc, ans.id asc
           limit 2)
        ) s), '[]'::jsonb) else null end) order by q.position)
      from doksana_game.round_questions q join doksana_content.question_versions v on v.id = q.question_version_id
      left join doksana_content.answers a on a.id = q.accepted_answer_id where q.round_id = r.id))
  from doksana_game.rounds r join doksana_game.daily_publications p on p.id = r.publication_id
    left join doksana_game.completed_results result on result.round_id = r.id where r.id = p_round;
$$;

revoke all on function doksana_game.snapshot(uuid, timestamptz) from public, anon, authenticated;
notify pgrst, 'reload schema';
commit;
