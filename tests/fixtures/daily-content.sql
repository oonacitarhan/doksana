-- prototype.sql'den sonra yüklenir. Hiçbir gerçek karşılaşmayı/nadirliği temsil etmez.
begin;
insert into doksana_content.questions(key, topic, pool_group)
select 'DEMO-0' || n, 'Sentetik deneme', 'prototype' from generate_series(2, 5) n;
insert into doksana_content.question_versions(id, question_key, revision, prompt, scope_note)
select ('90000000-0000-4000-8000-00000000000' || n)::uuid, 'DEMO-0' || n, 1,
  'Sentetik deneme ' || n || '. kadrodan bir futbolcunun adını ve soyadını yaz.',
  'Yalnız teknik denemenin örnek kadrosu; gerçek maç veya millî takım listesi değildir.'
from generate_series(2, 5) n;
insert into doksana_content.answers(question_version_id, entity_id, display_name, rarity_tier,
  rarity_rationale, rarity_confidence, goal_side)
select ('90000000-0000-4000-8000-00000000000' || n)::uuid, e.id, e.canonical_name,
  case when e.canonical_name = (array['Rüştü Reçber', 'İlhan Mansız', 'Arda Turan', 'Arda Güler'])[n - 1] then 5 else 2 end,
  'Sentetik test puanı; ölçüm veya üretim editör ataması değildir.', 'low',
  case when n % 2 = 0 then 'right' else 'left' end
from generate_series(2, 5) n cross join doksana_content.entities e where e.id::text like '91000000-%';
insert into doksana_content.answer_spellings(question_version_id, answer_id, spelling, kind, approved)
select question_version_id, id, display_name, 'canonical', true from doksana_content.answers
where question_version_id::text between '90000000-0000-4000-8000-000000000002' and '90000000-0000-4000-8000-000000000005';
insert into doksana_content.evidence(id, question_version_id, source_key, title, url, source_kind, checked_on, review_note)
select ('92000000-0000-4000-8000-00000000000' || n)::uuid,
  ('90000000-0000-4000-8000-00000000000' || n)::uuid,
  'SYNTHETIC', 'Yerel sentetik test tanımı', 'https://example.invalid/doksana-test',
  'Sentetik fixture', '2026-11-06', 'Harici tarihsel kanıt değildir; yalnız test kadrosunu tanımlar.'
from generate_series(2, 5) n;
insert into doksana_content.answer_evidence(question_version_id, answer_id, evidence_id)
select a.question_version_id, a.id, e.id from doksana_content.answers a
join doksana_content.evidence e on e.question_version_id = a.question_version_id
where a.question_version_id::text between '90000000-0000-4000-8000-000000000002' and '90000000-0000-4000-8000-000000000005';
update doksana_content.question_versions set scope_reviewed = true, answers_reviewed = true,
  aliases_reviewed = true, evidence_reviewed = true where question_key between 'DEMO-02' and 'DEMO-05';
update doksana_content.question_versions set status = 'published' where question_key between 'DEMO-02' and 'DEMO-05';
commit;
