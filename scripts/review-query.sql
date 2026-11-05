select coalesce(jsonb_agg(review order by question_key), '[]'::jsonb) from (
  select v.question_key, jsonb_build_object(
    'key', v.question_key, 'revision', v.revision, 'prompt', v.prompt,
    'scope_note', v.scope_note, 'editor_note', v.editor_note,
    'issues', doksana_content.publication_issues(v.id),
    'collisions', (select coalesce(jsonb_agg(normalized_key), '[]'::jsonb) from (
      select normalized_key from doksana_content.answer_spellings where question_version_id = v.id
      group by normalized_key having count(distinct answer_id) > 1 order by normalized_key) c),
    'answers', (select coalesce(jsonb_agg(jsonb_build_object(
      'display_name', a.display_name, 'points', a.points,
      'spellings', (select coalesce(jsonb_agg(jsonb_build_object(
        'spelling', s.spelling, 'normalized_key', s.normalized_key, 'approved', s.approved, 'ambiguous', s.ambiguous
      ) order by s.kind, s.spelling), '[]'::jsonb) from doksana_content.answer_spellings s where s.answer_id = a.id)
    ) order by a.display_name), '[]'::jsonb) from doksana_content.answers a where a.question_version_id = v.id),
    'evidence', (select coalesce(jsonb_agg(jsonb_build_object(
      'title', e.title, 'url', e.url, 'checked_on', e.checked_on, 'review_note', e.review_note
    ) order by e.source_key), '[]'::jsonb) from doksana_content.evidence e where e.question_version_id = v.id)
  ) as review
  from doksana_content.question_versions v
  where v.revision = (select max(latest.revision) from doksana_content.question_versions latest
    where latest.question_key = v.question_key)
) reviews;
