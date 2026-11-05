begin;

-- Yalnız özel şemanın sahibi çağırır; Data API/RPC yayını değildir.
create function doksana_content.import_research(document jsonb, document_digest text) returns jsonb
language plpgsql set search_path = '' as $$
declare q jsonb; a jsonb; source jsonb; source_key text; alias_value text;
  version_id uuid; entity_key uuid; answer_key uuid; next_revision integer;
begin
  if document->>'surum' is distinct from '1'
    or jsonb_typeof(document->'sorular') is distinct from 'array'
    or jsonb_typeof(document->'kaynaklar') is distinct from 'object'
    or jsonb_array_length(document->'sorular') = 0 then
    raise exception 'İnceleme dosyasının yapısı veya sürümü geçersiz.';
  end if;
  -- Aynı paket ve yeni soru revizyonlarının paralel içe aktarımını sıraya alır.
  perform pg_advisory_xact_lock(903, 3);
  if exists (select from doksana_content.research_imports where digest = document_digest) then
    return jsonb_build_object('digest', document_digest, 'imported', false);
  end if;
  insert into doksana_content.research_imports(digest, file_name, researched_on)
  values (document_digest, 'research/soru_havuzu_35.json', (document->>'tarih')::date);

  for q in select value from jsonb_array_elements(document->'sorular') loop
    if jsonb_typeof(q->'cevaplar') is distinct from 'array'
      or jsonb_typeof(q->'kaynaklar') is distinct from 'array'
      or jsonb_array_length(q->'cevaplar') = 0
      or (q->>'cevap_sayisi')::integer is distinct from jsonb_array_length(q->'cevaplar') then
      raise exception 'Cevap sayısı veya soru yapısı geçersiz: %', q->>'id';
    end if;
    insert into doksana_content.questions(key, topic, pool_group)
    values (q->>'id', q->>'konu', q->>'benzer_havuz_grubu') on conflict (key) do nothing;
    if exists (select from doksana_content.questions where key = q->>'id'
      and (topic <> q->>'konu' or pool_group <> q->>'benzer_havuz_grubu')) then
      raise exception 'Kalıcı soru konusu/grubu değişmiş; editör incelemesi gerekli: %', q->>'id';
    end if;
    select coalesce(max(revision), 0) + 1 into next_revision
      from doksana_content.question_versions where question_key = q->>'id';
    insert into doksana_content.question_versions(question_key, revision, prompt, scope_note, editor_note, import_digest)
    values (q->>'id', next_revision, q->>'soru', q->>'sinirlar', q->>'editor_notu', document_digest)
    returning id into version_id;

    for source_key in select value from jsonb_array_elements_text(q->'kaynaklar') loop
      source := document->'kaynaklar'->source_key;
      if source is null then raise exception 'Kaynak bulunamadı: %', source_key; end if;
      insert into doksana_content.evidence(question_version_id, source_key, title, url, source_kind, checked_on, review_note)
      values (version_id, source_key, source->>'ad', source->>'url', source->>'tur',
        (source->>'kontrol_tarihi')::date, source->>'inceleme_notu');
    end loop;

    for a in select value from jsonb_array_elements(q->'cevaplar') loop
      if jsonb_typeof(a->'ek_yazimlar') is distinct from 'array'
        or (a->>'puan')::integer is distinct from (a->>'nadirlik_kademesi')::integer * 20 then
        raise exception 'Cevap yazımları veya kademe/puan tutarsız: %', a->>'ad';
      end if;
      insert into doksana_content.entities(kind, canonical_name) values (q->>'cevap_turu', a->>'ad')
        on conflict (kind, canonical_name) do nothing;
      select id into entity_key from doksana_content.entities
        where kind = q->>'cevap_turu' and canonical_name = a->>'ad';
      insert into doksana_content.answers(question_version_id, entity_id, display_name, rarity_tier,
        rarity_rationale, measured_popularity)
      values (version_id, entity_key, a->>'ad', (a->>'nadirlik_kademesi')::smallint,
        a->>'nadirlik_gerekcesi', nullif(a->'olculmus_populerlik', 'null'::jsonb)) returning id into answer_key;
      insert into doksana_content.answer_spellings(question_version_id, answer_id, spelling, kind)
      values (version_id, answer_key, a->>'ad', 'canonical');
      insert into doksana_content.answer_spellings(question_version_id, answer_id, spelling, kind)
      values (version_id, answer_key, a->>'ascii_yazim', 'ascii') on conflict (answer_id, spelling) do nothing;
      for alias_value in select value from jsonb_array_elements_text(a->'ek_yazimlar') loop
        insert into doksana_content.answer_spellings(question_version_id, answer_id, spelling, kind)
        values (version_id, answer_key, alias_value, 'alias') on conflict (answer_id, spelling) do nothing;
      end loop;
    end loop;
  end loop;
  return jsonb_build_object('digest', document_digest, 'imported', true);
end;
$$;
revoke all on function doksana_content.import_research(jsonb, text) from public;
commit;
