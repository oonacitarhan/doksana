begin;

create function doksana_game.round_answers_at(p_round uuid, at_time timestamptz)
returns jsonb language plpgsql stable set search_path = '' as $$
declare
  item doksana_game.rounds;
  publication doksana_game.daily_publications;
  locked boolean;
  questions_json jsonb;
  total_top_tier integer;
begin
  if not exists (select 1 from doksana_game.completed_results where round_id = p_round) then
    raise insufficient_privilege using message = 'Cevap havuzu yalnız tamamlanan turlarda açılır.';
  end if;

  select * into item from doksana_game.rounds where id = p_round;
  select * into publication from doksana_game.daily_publications where id = item.publication_id;
  if not found then
    raise insufficient_privilege using message = 'Tur bulunamadı.';
  end if;

  locked := item.mode = 'official'
    and publication.play_date >= (at_time at time zone 'Europe/Istanbul')::date;

  select
    jsonb_agg(
      jsonb_build_object(
        'position', q.position,
        'prompt', v.prompt,
        'player_answer', accepted.display_name,
        'player_tier', accepted.rarity_tier,
        'top_tier_count', (
          select count(*)::integer
          from doksana_content.answers a
          where a.question_version_id = q.question_version_id
            and a.rarity_tier = 5
        ),
        'answers', coalesce(
          (
            select jsonb_agg(
              jsonb_build_object(
                'display_name', a.display_name,
                'tier', a.rarity_tier,
                'points', a.points,
                'player_answer', coalesce(a.id = q.accepted_answer_id, false)
              )
              order by a.rarity_tier desc, a.display_name asc
            )
            from doksana_content.answers a
            where a.question_version_id = q.question_version_id
              and a.rarity_tier is not null
              and (not locked or a.rarity_tier < 5 or a.id = q.accepted_answer_id)
          ),
          '[]'::jsonb
        )
      )
      order by q.position
    ),
    coalesce(
      sum(
        (
          select count(*)::integer
          from doksana_content.answers a
          where a.question_version_id = q.question_version_id
            and a.rarity_tier = 5
        )
      )::integer,
      0
    )
  into questions_json, total_top_tier
  from doksana_game.round_questions q
  join doksana_content.question_versions v on v.id = q.question_version_id
  left join doksana_content.answers accepted on accepted.id = q.accepted_answer_id
  where q.round_id = p_round;

  return jsonb_build_object(
    'round_id', item.id,
    'mode', item.mode,
    'play_date', publication.play_date,
    'top_tier_locked', locked,
    'top_tier_count', total_top_tier,
    'unlocks_at', case when locked then publication.closes_at else null end,
    'server_now', at_time,
    'questions', questions_json
  );
end;
$$;

create function public.doksana_get_round_answers(p_hash text, p_round uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare at_time timestamptz;
begin
  perform doksana_game.lock_owned(p_hash, p_round);
  at_time := clock_timestamp();
  perform doksana_game.reconcile_round(p_round, at_time);
  return doksana_game.round_answers_at(p_round, at_time);
end;
$$;

revoke all on function doksana_game.round_answers_at(uuid, timestamptz) from public, anon, authenticated, service_role;
revoke all on function public.doksana_get_round_answers(text, uuid) from public, anon, authenticated;
grant execute on function public.doksana_get_round_answers(text, uuid) to service_role;
notify pgrst, 'reload schema';

commit;
