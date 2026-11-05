import { readFileSync } from 'node:fs'
import { afterAll, beforeAll, beforeEach, describe, expect, it } from 'vitest'
import { createDatabase } from '../../scripts/database'
import { importResearch } from '../../scripts/research'

let db: Awaited<ReturnType<typeof createDatabase>>
const source = readFileSync('research/soru_havuzu_35.json', 'utf8')
beforeAll(async () => { db = await createDatabase() })
afterAll(() => { db?.close() })
let firstImport = false
beforeEach(() => {
  db.sql('truncate doksana_content.research_imports, doksana_content.entities, doksana_content.questions cascade;')
  firstImport = importResearch(db.sql, source).imported
})

describe('Kaynaklı inceleme içe aktarımı', () => {
  it('35 soru ve 346 cevabı puan uydurmadan içe aktarır; aynı dosya ikinci kez kayıt üretmez', () => {
    expect(firstImport).toBe(true)
    expect(importResearch(db.sql, source).imported).toBe(false)
    expect(db.sql(`select json_build_array(
      (select count(*) from doksana_content.question_versions),
      (select count(*) from doksana_content.answers),
      (select count(*) from doksana_content.entities),
      (select count(distinct source_key) from doksana_content.evidence),
      (select count(*) from doksana_content.answers where points is not null),
      (select count(*) from doksana_content.question_versions where status = 'published'));`))
      .toBe('[35, 346, 204, 37, 0, 0]')
  })

  it('havuzdaki 35 sorunun tamamının yayımlanmasını reddeder', () => {
    expect(db.sql(`select count(*) from doksana_content.question_versions
      where cardinality(doksana_content.publication_issues(id)) > 0;`)).toBe('35')
    expect(() => db.sql(`update doksana_content.question_versions set status = 'published';`)).toThrow(/Yayın koşulları/)
  })

  it('hatalı bir kaynakta bütün içe aktarımı geri alır', () => {
    const changed = JSON.parse(source)
    changed.sorular[34].kaynaklar = ['OLMAYAN_KAYNAK']
    expect(() => importResearch(db.sql, JSON.stringify(changed))).toThrow(/Kaynak bulunamadı/)
    expect(db.sql('select count(*) from doksana_content.research_imports;')).toBe('1')
    expect(db.sql('select count(*) from doksana_content.question_versions;')).toBe('35')
  })

  it('değişen dosyayı yeni revizyon yapar; eski metni korur ve SQL işaretlerini veri olarak tutar', () => {
    const changed = JSON.parse(source)
    changed.sorular = [changed.sorular[0]]
    changed.sorular[0].soru = "'<script>yalnız veri</script>\\n; drop schema public; --"
    importResearch(db.sql, JSON.stringify(changed))
    expect(db.sql("select count(*) from doksana_content.question_versions where question_key = 'Q01';")).toBe('2')
    expect(db.sql("select prompt from doksana_content.question_versions where question_key = 'Q01' and revision = 2;"))
      .toBe(changed.sorular[0].soru)
    expect(db.sql("select count(*) from pg_namespace where nspname = 'public';")).toBe('1')
  })
})
