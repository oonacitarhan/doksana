-- Tamamen sentetik deneme kadrosu; gerçek maç veya ölçülmüş nadirlik iddiası yok.
begin;
insert into doksana_content.questions(key, topic, pool_group)
values ('DEMO-01', 'Sentetik deneme', 'prototype');
insert into doksana_content.question_versions(id, question_key, revision, prompt, scope_note)
values ('90000000-0000-4000-8000-000000000001', 'DEMO-01', 1,
  'Sentetik deneme kadromuzda yer alan bir futbolcunun adını ve soyadını yaz.',
  'Yalnız bu teknik deneme için hazırlanmış örnek kadro; gerçek maç veya millî takım listesi değildir.');
insert into doksana_content.entities(id, kind, canonical_name) values
  ('91000000-0000-4000-8000-000000000001', 'futbolcu', 'Arda Güler'),
  ('91000000-0000-4000-8000-000000000002', 'futbolcu', 'Arda Turan'),
  ('91000000-0000-4000-8000-000000000003', 'futbolcu', 'İlhan Mansız'),
  ('91000000-0000-4000-8000-000000000004', 'futbolcu', 'Rüştü Reçber');
insert into doksana_content.answers(question_version_id, entity_id, display_name, rarity_tier,
  rarity_rationale, rarity_confidence, goal_side)
select '90000000-0000-4000-8000-000000000001', id, canonical_name,
  case canonical_name when 'Arda Güler' then 5 when 'Arda Turan' then 2 when 'İlhan Mansız' then 4 else 1 end,
  'Sentetik test puanı; popülerlik ölçümü veya üretim editör ataması değildir.', 'low', 'left'
from doksana_content.entities where id::text like '91000000-%';
insert into doksana_content.answer_spellings(question_version_id, answer_id, spelling, kind, approved)
select question_version_id, id, display_name, 'canonical', true from doksana_content.answers
where question_version_id = '90000000-0000-4000-8000-000000000001';
insert into doksana_content.answer_spellings(question_version_id, answer_id, spelling, kind, ambiguous)
select question_version_id, id, 'Arda', 'alias', true from doksana_content.answers
where display_name in ('Arda Güler', 'Arda Turan');
insert into doksana_content.evidence(id, question_version_id, source_key, title, url, source_kind, checked_on, review_note)
values ('92000000-0000-4000-8000-000000000001', '90000000-0000-4000-8000-000000000001',
  'SYNTHETIC', 'Yerel sentetik test tanımı', 'https://example.invalid/doksana-test',
  'Sentetik fixture', '2026-11-05', 'Harici tarihsel kanıt değildir; yalnız test kadrosunu tanımlar.');
insert into doksana_content.answer_evidence(question_version_id, answer_id, evidence_id)
select question_version_id, id, '92000000-0000-4000-8000-000000000001' from doksana_content.answers
where question_version_id = '90000000-0000-4000-8000-000000000001';
update doksana_content.question_versions set scope_reviewed = true, answers_reviewed = true,
  aliases_reviewed = true, evidence_reviewed = true where question_key = 'DEMO-01';
update doksana_content.question_versions set status = 'published' where question_key = 'DEMO-01';
insert into doksana_game.prototype_config(singleton, question_version_id)
values (true, '90000000-0000-4000-8000-000000000001');
commit;
