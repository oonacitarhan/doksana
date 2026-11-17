import { createDatabase } from './database.ts'
import { canonical, catalogSql, httpsMigrationsSql, restoreDataSql, snapshotSql } from './hosted-https.ts'
import type { Backup, Catalog, Snapshot } from './hosted-https.ts'

/** Restore komutu yalnız bu fonksiyonun oluşturduğu boş PG17 container'ına gider. */
export async function verifyInTemporaryDatabase(backup: Backup) {
  let db: Awaited<ReturnType<typeof createDatabase>> | undefined
  let stage = 'geçici DB başlangıcı'
  try {
    db = await createDatabase('none', false, undefined, '000000000000', 17)
    stage = 'migration kaynaklarının yeniden uygulanması'
    db.sql(httpsMigrationsSql(backup.migrations))
    stage = 'tablo verilerinin geri yüklenmesi'
    db.sql(restoreDataSql(backup.snapshot))
    stage = 'şema karşılaştırması'
    const catalog = JSON.parse(db.sql("set search_path=''; " + catalogSql)) as Catalog
    const differences=Object.keys(catalog).filter(key => canonical(catalog[key]) !== canonical(backup.snapshot.catalog[key]))
    if (differences.length) { stage += ' (' + differences.join(',') + ')';throw new Error('catalog') }
    stage = 'veri ve sequence karşılaştırması'
    const restored = JSON.parse(db.sql(snapshotSql(catalog), 32)) as Snapshot
    if (canonical(restored) !== canonical(backup.snapshot)) {
      const changed=restored.tables.filter(t => backup.snapshot.tables.find(old => old.schema===t.schema&&old.name===t.name)?.rows !== t.rows).map(t=>t.schema+'.'+t.name)
      stage += ' (' + changed.join(',') + (canonical(restored.sequences)!==canonical(backup.snapshot.sequences) ? '; sequences' : '') + ')'
      throw new Error('data')
    }
    // Restore sonrası yetki sınırı da korunmalı.
    let denied = false
    try { db.sql('set role anon;select * from doksana_auth.sessions;') } catch { denied = true }
    if (!denied) throw new Error('permissions')
  } catch {
    throw new Error('Yedek geri yükleme provası başarısız: '+stage+'; canlı migration uygulanmadı. Veri/hata gövdesi loglanmadı.')
  } finally { db?.close() }
}
