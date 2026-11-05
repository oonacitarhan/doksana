begin;
-- Belirsiz kısa adlar korunur; oyun RPC’si bunlarda ad ve soyad ister.
alter table doksana_content.answer_spellings add column ambiguous boolean not null default false;
alter table doksana_content.answer_spellings add constraint accepted_or_ambiguous check (not (approved and ambiguous));

create or replace function doksana_content.publication_issues(version_id uuid) returns text[]
language sql stable set search_path = '' as $$
  select array(
    select issue from (
      select 'Soru sürümü bulunamadı.' as issue where not exists (
        select from doksana_content.question_versions where id = version_id)
      union all
      select 'Kapsam, tam cevap kümesi, alias ve kaynak incelemesi tamamlanmalı.'
      where exists (select from doksana_content.question_versions where id = version_id
        and not (scope_reviewed and answers_reviewed and aliases_reviewed and evidence_reviewed))
      union all
      select 'En az bir cevap ve bir 100 puanlık cevap gerekli.' where not exists (
        select from doksana_content.answers where question_version_id = version_id and points = 100)
      union all
      select 'Her cevapta kademe, nadirlik gerekçesi/güveni ve sabit sağ/sol yön gerekli.' where exists (
        select from doksana_content.answers where question_version_id = version_id
        and (rarity_tier is null or nullif(btrim(rarity_rationale), '') is null
          or rarity_confidence is null or goal_side is null))
      union all
      select 'Her cevap en az bir kaynakla ilişkilendirilmeli.' where exists (
        select from doksana_content.answers a where a.question_version_id = version_id and not exists (
          select from doksana_content.answer_evidence e where e.answer_id = a.id))
      union all
      select 'Her cevabın kanonik yazımı onaylanmalı; ek yazımlar kabul veya belirsiz olarak incelenmeli.' where exists (
        select from doksana_content.answers a where a.question_version_id = version_id and not exists (
          select from doksana_content.answer_spellings s where s.answer_id = a.id and s.approved
            and s.kind = 'canonical' and s.spelling = a.display_name))
        or exists (select from doksana_content.answer_spellings where question_version_id = version_id and not (approved or ambiguous))
      union all
      select 'Soru içinde farklı cevaplara giden normalize yazım çakışması var.' where exists (
        select normalized_key from doksana_content.answer_spellings where question_version_id = version_id
        group by normalized_key having count(distinct answer_id) > 1 and bool_or(not ambiguous))
    ) checks order by issue
  );
$$;

commit;
