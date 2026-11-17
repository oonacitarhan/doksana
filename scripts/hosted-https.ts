import { createCipheriv, createDecipheriv, createHash, randomBytes } from 'node:crypto'
import type { Migration } from './hosted-migrations.ts'

export type Query = (sql: string, readOnly: boolean, options?: { responseLimit: 'backup' }) => Promise<Record<string, unknown>[]>
const schemas = ['doksana_content', 'doksana_game', 'doksana_auth', 'doksana_admin', 'doksana_ops', 'doksana_migrations']
const hash = (value: string) => createHash('sha256').update(value).digest('hex')
export function literal(value: string) {
  let tag = '$doksana_' + hash(value).slice(0, 16) + '$'
  while (value.includes(tag)) tag = tag.slice(0, -1) + 'x$'
  return tag + value + tag
}
const ident = (value: string) => '"' + value.replaceAll('"', '""') + '"'
const relation = (schema: string, name: string) => ident(schema) + '.' + ident(name)
const scope = '(' + schemas.map(literal).join(',') + ')'

export function canonical(value: unknown): string {
  if (Array.isArray(value)) return '[' + value.map(canonical).join(',') + ']'
  if (value && typeof value === 'object') return '{' + Object.entries(value).sort(([a], [b]) => a.localeCompare(b)).map(([key, item]) => JSON.stringify(key) + ':' + canonical(item)).join(',') + '}'
  return JSON.stringify(value)
}

/** Tek transaction; API bağlantı havuzunda session kilidi bırakmaz. */
export function httpsMigrationsSql(items: Migration[]) {
  if (!items.length) throw new Error('Migration listesi boş.')
  const names = new Set<string>()
  for (const item of items) {
    if (!/^\d{12}_[a-z0-9_]+\.sql$/.test(item.name) || names.has(item.name) || !/^begin;/i.test(item.sql.trim()) || !/commit;\s*$/i.test(item.sql)) throw new Error('Migration dosyası geçersiz.')
    names.add(item.name)
  }
  const blocks = items.map(item => {
    const checksum = hash(item.sql)
    const body = item.sql.trim().replace(/^begin;/i, '').replace(/commit;\s*$/i, '')
    const block = `begin
      if exists(select 1 from doksana_migrations.applied where filename=${literal(item.name)} and checksum<>${literal(checksum)}) then raise exception 'Migration checksum değişmiş.'; end if;
      if not exists(select 1 from doksana_migrations.applied where filename=${literal(item.name)}) then
        execute ${literal(body)};
        insert into doksana_migrations.applied(filename,checksum) values(${literal(item.name)},${literal(checksum)});
      end if;
    end;`
    return 'do '+literal(block)+';'
  })
  return `begin;
    select pg_advisory_xact_lock(hashtextextended('doksana:migrations',4195));
    do $bootstrap$ begin
      if to_regclass('doksana_migrations.applied') is null then
        if exists(select 1 from pg_namespace where nspname in ${scope}) then raise exception 'Mevcut şemanın migration geçmişi bilinmiyor.'; end if;
        create schema doksana_migrations;
        create table doksana_migrations.applied(filename text primary key,checksum text not null check(checksum~'^[a-f0-9]{64}$'),applied_at timestamptz not null default clock_timestamp());
        alter table doksana_migrations.applied enable row level security;
        revoke all on schema doksana_migrations from public,anon,authenticated,service_role;
        revoke all on doksana_migrations.applied from public,anon,authenticated,service_role;
      end if;
    end; $bootstrap$;
    do $history$ begin
      if exists(select 1 from doksana_migrations.applied where filename not in (${[...names].map(literal).join(',')})) then raise exception 'DB migration geçmişi bu sürümden ileride.'; end if;
    end; $history$;
    ${blocks.join('\n')}
    notify pgrst,'reload schema';
    commit;`
}

export type Table = { schema: string; name: string; columns: { name: string; generated: string }[]; dependencies: string[] }
export type Catalog = { tables: Table[]; sequences: { schema: string; name: string }[]; [key: string]: unknown }
export type Snapshot = { catalog: Catalog; tables: { schema: string; name: string; rows: string }[]; sequences: { schema: string; name: string; last_value: string; is_called: boolean }[] }
export type Backup = { format: 'doksana-https-backup-v1'; project: string; created_at: string; migrations: Migration[]; snapshot: Snapshot }

// DDL, RLS, politikalar ve fonksiyonlar migration kaynaklarından yeniden üretilir.
// Katalog farkı varsa geri yükleme provası başarısız olur; eksik şemayla devam edilmez.
export const catalogSql = `select jsonb_build_object(
  'tables',coalesce((select jsonb_agg(jsonb_build_object(
    'schema',n.nspname,'name',c.relname,'rls',c.relrowsecurity,'force_rls',c.relforcerowsecurity,'options',to_jsonb(c.reloptions),
    'columns',(select jsonb_agg(jsonb_build_object('name',a.attname,'type',format_type(a.atttypid,a.atttypmod),'collation',(select collname from pg_collation where oid=a.attcollation),'not_null',a.attnotnull,'generated',a.attgenerated,'identity',a.attidentity,'default',pg_get_expr(d.adbin,d.adrelid)) order by a.attnum) from pg_attribute a left join pg_attrdef d on d.adrelid=a.attrelid and d.adnum=a.attnum where a.attrelid=c.oid and a.attnum>0 and not a.attisdropped),
    'dependencies',coalesce((select jsonb_agg(distinct rn.nspname||'.'||rc.relname order by rn.nspname||'.'||rc.relname) from pg_constraint fk join pg_class rc on rc.oid=fk.confrelid join pg_namespace rn on rn.oid=rc.relnamespace where fk.conrelid=c.oid and fk.contype='f' and fk.confrelid<>c.oid),'[]'::jsonb)
  ) order by n.nspname,c.relname) from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname in ${scope} and c.relkind='r'),'[]'::jsonb),
  'constraints',coalesce((select jsonb_agg(jsonb_build_object('schema',n.nspname,'table',c.relname,'name',k.conname,'definition',pg_get_constraintdef(k.oid)) order by n.nspname,c.relname,k.conname) from pg_constraint k join pg_class c on c.oid=k.conrelid join pg_namespace n on n.oid=c.relnamespace where n.nspname in ${scope}),'[]'::jsonb),
  'indexes',coalesce((select jsonb_agg(jsonb_build_object('schema',schemaname,'table',tablename,'name',indexname,'definition',indexdef) order by schemaname,tablename,indexname) from pg_indexes where schemaname in ${scope}),'[]'::jsonb),
  'functions',coalesce((select jsonb_agg(jsonb_build_object('schema',n.nspname,'name',p.proname,'arguments',pg_get_function_identity_arguments(p.oid),'definition',pg_get_functiondef(p.oid)) order by n.nspname,p.proname,pg_get_function_identity_arguments(p.oid)) from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname in ${scope} or (n.nspname='public' and p.proname like 'doksana_%')),'[]'::jsonb),
  'triggers',coalesce((select jsonb_agg(jsonb_build_object('schema',n.nspname,'table',c.relname,'name',t.tgname,'enabled',t.tgenabled,'definition',pg_get_triggerdef(t.oid)) order by n.nspname,c.relname,t.tgname) from pg_trigger t join pg_class c on c.oid=t.tgrelid join pg_namespace n on n.oid=c.relnamespace where n.nspname in ${scope} and not t.tgisinternal),'[]'::jsonb),
  'views',coalesce((select jsonb_agg(jsonb_build_object('schema',n.nspname,'name',c.relname,'definition',pg_get_viewdef(c.oid),'options',to_jsonb(c.reloptions)) order by n.nspname,c.relname) from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname in ${scope} and c.relkind='v'),'[]'::jsonb),
  'policies',coalesce((select jsonb_agg(to_jsonb(p) order by schemaname,tablename,policyname) from pg_policies p where schemaname in ${scope}),'[]'::jsonb),
  'sequences',coalesce((select jsonb_agg(jsonb_build_object('schema',n.nspname,'name',c.relname,'start',s.seqstart::text,'increment',s.seqincrement::text,'min',s.seqmin::text,'max',s.seqmax::text,'cache',s.seqcache::text,'cycle',s.seqcycle) order by n.nspname,c.relname) from pg_sequence s join pg_class c on c.oid=s.seqrelid join pg_namespace n on n.oid=c.relnamespace where n.nspname in ${scope}),'[]'::jsonb),
  'unsupported',coalesce((select jsonb_agg(name order by name) from (
    select n.nspname||'.'||c.relname as name from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname in ${scope} and c.relkind not in ('r','v','S','i')
    union all select n.nspname||'.'||t.typname from pg_type t join pg_namespace n on n.oid=t.typnamespace where n.nspname in ${scope} and t.typtype in ('d','e','r','m')
  ) unsupported),'[]'::jsonb)
) as catalog`

export function snapshotSql(catalog: Catalog) {
  if (!catalog.tables.length || !catalog.tables.some(t => t.schema === 'doksana_migrations' && t.name === 'applied')) throw new Error('Uygulama migration kaydı gerekli.')
  if (canonical(catalog.unsupported) !== '[]') throw new Error('Yedek biçiminin desteklemediği şema nesnesi var.')
  const tables = catalog.tables.map(t => `jsonb_build_object('schema',${literal(t.schema)},'name',${literal(t.name)},'rows',(select coalesce(jsonb_agg(to_jsonb(r) order by (to_jsonb(r)::text) collate "C"),'[]'::jsonb)::text from ${relation(t.schema,t.name)} r))`)
  const sequences = catalog.sequences.map(s => `jsonb_build_object('schema',${literal(s.schema)},'name',${literal(s.name)},'last_value',(select last_value::text from ${relation(s.schema,s.name)}),'is_called',(select is_called from ${relation(s.schema,s.name)}))`)
  return `begin isolation level repeatable read read only;
    set local timezone='UTC'; set local search_path=''; set local lock_timeout='5s';
    lock table ${catalog.tables.map(t => relation(t.schema,t.name)).join(',')} in access share mode;
    select jsonb_build_object('catalog',(${catalogSql}),'tables',jsonb_build_array(${tables.join(',')}),'sequences',jsonb_build_array(${sequences.join(',')})) as snapshot;
    commit;`
}

export function checkHistory(items: Migration[], applied: { filename: string; checksum: string }[]) {
  const files = new Map(items.map(item => [item.name, item]))
  for (const row of applied) if (!files.has(row.filename) || hash(files.get(row.filename)!.sql) !== row.checksum) throw new Error('Migration geçmişi veya checksum depoyla eşleşmiyor.')
  const done = new Set(applied.map(row => row.filename))
  // Geçmişe sonradan dosya eklemek de sıralamayı bozar.
  const pending = items.filter(item => !done.has(item.name))
  if (pending.length && applied.some(row => row.filename > pending[0].name)) throw new Error('Bekleyen migration geçmişin arasına eklenmiş.')
  return pending
}

export async function captureBackup(query: Query, items: Migration[], project: string): Promise<Backup> {
  const catalog = (await query('set local search_path=\'\'; ' + catalogSql, true))[0].catalog as Catalog
  const snapshot = (await query(snapshotSql(catalog), true, { responseLimit: 'backup' }))[0].snapshot as Snapshot
  if (canonical(catalog) !== canonical(snapshot.catalog)) throw new Error('Yedek sırasında şema değişti; tekrar dene.')
  const ledger = snapshot.tables.find(t => t.schema === 'doksana_migrations' && t.name === 'applied')
  if (!ledger) throw new Error('Migration kaydı yedekte yok.')
  const applied = JSON.parse(ledger.rows) as { filename: string; checksum: string }[]
  checkHistory(items, applied)
  const names = new Set(applied.map(row => row.filename))
  return { format: 'doksana-https-backup-v1', project, created_at: new Date().toISOString(), migrations: items.filter(item => names.has(item.name)), snapshot }
}

export function restoreDataSql(snapshot: Snapshot) {
  const all = new Map(snapshot.catalog.tables.map(t => [t.schema+'.'+t.name, t]))
  const ordered: Table[] = []
  while (ordered.length < all.size) {
    const done = new Set(ordered.map(t => t.schema+'.'+t.name))
    const next = [...all.entries()].filter(([name,t]) => !done.has(name) && t.dependencies.every(d => done.has(d)))
    if (!next.length) throw new Error('Döngüsel veya kapsam dışı foreign key; otomatik geri yükleme kapalı.')
    ordered.push(...next.map(([,t]) => t))
  }
  const rows = new Map(snapshot.tables.map(t => [t.schema+'.'+t.name, t.rows]))
  const inserts = ordered.map(t => {
    const data = rows.get(t.schema+'.'+t.name)
    if (!data || !Array.isArray(JSON.parse(data))) throw new Error('Yedek tablo verisi eksik.')
    const columns = t.columns.filter(c => !c.generated).map(c => ident(c.name)).join(',')
    return `insert into ${relation(t.schema,t.name)} (${columns}) overriding system value select ${columns} from jsonb_populate_recordset(null::${relation(t.schema,t.name)},${literal(data)}::jsonb);`
  })
  // Yalnız boş, yalıtılmış restore provasında kullanılır. FK/check/RLS korunur;
  // yayın/süreye bağlı USER trigger'lar veriyi yeniden oynatırken geçici kapanır.
  return `begin; set local timezone='UTC';
    ${ordered.map(t => `alter table ${relation(t.schema,t.name)} disable trigger user;`).join('\n')}
    truncate ${ordered.map(t => relation(t.schema,t.name)).join(',')};
    ${inserts.join('\n')}
    ${snapshot.sequences.map(s => `select setval(${literal(relation(s.schema,s.name))}::regclass,${literal(s.last_value)}::bigint,${s.is_called ? 'true' : 'false'});`).join('\n')}
    ${ordered.map(t => `alter table ${relation(t.schema,t.name)} enable trigger user;`).join('\n')}
    commit;`
}

function keyBytes(key: string) {
  if (!/^[A-Za-z0-9_-]{43}$/.test(key) || Buffer.from(key,'base64url').length !== 32) throw new Error('Yedek anahtarı geçersiz.')
  return Buffer.from(key,'base64url')
}
export function encryptBackup(backup: Backup, key: string) {
  const plain = JSON.stringify(backup), nonce = randomBytes(12)
  const cipher = createCipheriv('aes-256-gcm',keyBytes(key),nonce)
  cipher.setAAD(Buffer.from('doksana-https-backup-v1'))
  const encrypted = Buffer.concat([cipher.update(plain,'utf8'),cipher.final()])
  return JSON.stringify({ format:'doksana-https-encrypted-v1', nonce:nonce.toString('base64url'), tag:cipher.getAuthTag().toString('base64url'), sha256:hash(plain), data:encrypted.toString('base64url') })+'\n'
}
export function decryptBackup(input: string, key: string): Backup {
  try {
    const envelope = JSON.parse(input)
    if (envelope.format !== 'doksana-https-encrypted-v1') throw new Error()
    const decipher = createDecipheriv('aes-256-gcm',keyBytes(key),Buffer.from(envelope.nonce,'base64url'))
    decipher.setAAD(Buffer.from('doksana-https-backup-v1')); decipher.setAuthTag(Buffer.from(envelope.tag,'base64url'))
    const plain = Buffer.concat([decipher.update(Buffer.from(envelope.data,'base64url')),decipher.final()]).toString('utf8')
    if (hash(plain) !== envelope.sha256) throw new Error()
    const backup = JSON.parse(plain) as Backup
    if (backup.format !== 'doksana-https-backup-v1' || !/^[a-z]{20}$/.test(backup.project) || !backup.migrations.length || !backup.snapshot.tables.length) throw new Error()
    return backup
  } catch { throw new Error('Yedek kimlik doğrulaması veya biçimi geçersiz.') }
}

export function managementQuery(project: string, token: string, fetcher: typeof fetch = fetch): Query {
  if (!/^[a-z]{20}$/.test(project) || !token) throw new Error('Supabase proje/token ayarı geçersiz.')
  return async (sql, readOnly, options) => {
    if (options?.responseLimit === 'backup' && !readOnly) throw new Error('Büyük yanıt bütçesi yalnız salt okunur yedek için kullanılabilir.')
    const maxBytes = (options?.responseLimit === 'backup' ? 32 : 8) * 1024 * 1024
    let response: Response
    try {
      response = await fetcher(`https://api.supabase.com/v1/projects/${project}/database/query`,{
        method:'POST',redirect:'error',signal:AbortSignal.timeout(60_000),
        headers:{Authorization:`Bearer ${token}`,'Content-Type':'application/json'},body:JSON.stringify({query:sql,read_only:readOnly}),
      })
    } catch { throw new Error('Supabase HTTPS bağlantısı tamamlanamadı; yazma sonucunu yeniden denemeden önce migration kaydını kontrol et.') }
    if (!response.ok) { await response.body?.cancel(); throw new Error('Supabase HTTPS SQL HTTP '+response.status+'; hassas hata gövdesi yazdırılmadı.') }
    const reader = response.body?.getReader()
    if (!reader) throw new Error('SQL yanıtı boş.')
    const parts: Uint8Array[] = []; let size=0
    for (;;) {
      const {done,value}=await reader.read(); if(done) break
      size+=value.length
      if(size>maxBytes) { await reader.cancel(); throw new Error('SQL yanıtı '+maxBytes/1024/1024+' MiB sınırını aşıyor; özel yedek yolu gerekli.') }
      parts.push(value)
    }
    try {
      const result: unknown = JSON.parse(Buffer.concat(parts).toString('utf8'))
      if(!Array.isArray(result)) throw new Error()
      return result as Record<string,unknown>[]
    } catch { throw new Error('SQL yanıtı geçersiz; yedek/işlem başarılı sayılmadı.') }
  }
}
