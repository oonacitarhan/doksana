import { spawnSync } from 'node:child_process'
import { readFileSync, writeFileSync, appendFileSync, mkdirSync, chmodSync } from 'node:fs'
import { randomBytes, createCipheriv, createHash } from 'node:crypto'
import { parseEnv } from 'node:util'
import { checkBetaConnections } from './beta-settings.ts'
import { betaDemoSql } from './beta-demo.ts'
import { loadMigrations, migrationsSql } from './hosted-migrations.ts'

// Hosted proje PG17; istemci sabit resmî imajdır. DB parolası Docker argümanına yazılmaz.
const image='postgres:17-alpine@sha256:3540c0362c809df084ffac0ae69fe794515f9de92692f02178bcdce0ef0302ac'
const flags=process.argv.slice(2)
if(flags.some(flag=>!['--apply','--backup','--seed-demo'].includes(flag)))throw new Error('Geçersiz DB komutu.')
const values=parseEnv(readFileSync('.dev.vars','utf8'))
const connection=values.DATABASE_URL
if(!connection||!checkBetaConnections(values).find(check=>check.id==='database')?.ok)throw new Error('Aynı proje için TLS direct/session DATABASE_URL ayarı gerekli.')
const url=new URL(connection)
const pg={PGHOST:url.hostname,PGPORT:url.port||'5432',PGUSER:decodeURIComponent(url.username),PGPASSWORD:decodeURIComponent(url.password),PGDATABASE:url.pathname.slice(1),PGSSLMODE:url.searchParams.get('sslmode')!,PGCONNECT_TIMEOUT:'10'}
if(Object.values(pg).some(value=>/[\r\n\0]/.test(value)))throw new Error('DB bağlantı alanı geçersiz.')
function command(tool:'psql'|'pg_dump',args:string[],input?:string){
  const result=spawnSync('docker',['run','--rm','--interactive','--network','host','--user','postgres','--read-only','--cap-drop','ALL','--security-opt','no-new-privileges','--pids-limit','64','--memory','256m',...Object.keys(pg).flatMap(key=>['--env',key]),image,tool,...args],{input,env:{...process.env,...pg},encoding:'utf8',timeout:120000,maxBuffer:32*1024*1024})
  if(result.error||result.status!==0){
    mkdirSync('.local',{recursive:true,mode:0o700});writeFileSync('.local/beta-db-hata.log',result.stderr||'DB işlemi tamamlanamadı.',{mode:0o600});chmodSync('.local/beta-db-hata.log',0o600)
    throw new Error('DB işlemi tamamlanamadı; özel hata kaydı .local/beta-db-hata.log içinde. Parola/bağlantı chate yazılmadı.')
  }
  return result.stdout.trim()
}
const sql=(input:string)=>command('psql',['-X','-q','-A','-t','-v','ON_ERROR_STOP=1'],input)
const state=JSON.parse(sql("begin read only;select jsonb_build_object('server_major',current_setting('server_version_num')::integer/10000,'database_bytes',pg_database_size(current_database()),'ledger_exists',to_regclass('doksana_migrations.applied')is not null,'app_schemas',(select count(*)from pg_namespace where nspname in ('doksana_content','doksana_game','doksana_auth','doksana_admin','doksana_ops')));commit;")) as {server_major:number;database_bytes:number;ledger_exists:boolean;app_schemas:number}
console.log(JSON.stringify(state))
if(state.server_major!==17)throw new Error('DB ana sürümü bu istemci/yedek profiliyle eşleşmiyor.')
if(flags.includes('--apply')&&state.app_schemas>0&&!state.ledger_exists)throw new Error('Mevcut uygulama şemasının migration geçmişi bilinmiyor; otomatik kurulum durduruldu.')
if(flags.includes('--backup')||flags.includes('--apply')||flags.includes('--seed-demo')){
  const schemas=['public','doksana_content','doksana_game','doksana_auth','doksana_admin','doksana_ops','doksana_migrations']
  const existing=JSON.parse(sql(`begin read only;select jsonb_agg(nspname)from pg_namespace where nspname in (${schemas.map(schema=>`'${schema}'`).join(',')});commit;`))as string[]
  if(!existing.every(schema=>schemas.includes(schema)))throw new Error('Yedek şeması geçersiz.')
  const dump=command('pg_dump',['--format=plain','--no-owner',...existing.map(schema=>'--schema='+schema)])
  let key=values.BACKUP_ENCRYPTION_KEY
  if(!key){key=randomBytes(32).toString('base64url');appendFileSync('.dev.vars','\n# Yedek anahtarı Worker’a yüklenmez; yedekten ayrı güvenli kopyası tutulmalı.\nBACKUP_ENCRYPTION_KEY='+key+'\n');chmodSync('.dev.vars',0o600)}
  if(!/^[A-Za-z0-9_-]{43}$/.test(key))throw new Error('Yedek anahtarı biçimi geçersiz.')
  const date=new Date().toISOString(),nonce=randomBytes(12)
  const cipher=createCipheriv('aes-256-gcm',Buffer.from(key,'base64url'),nonce)
  cipher.setAAD(Buffer.from('doksana-beta-backup:v1:'+date))
  const encrypted=Buffer.concat([cipher.update(dump,'utf8'),cipher.final()])
  mkdirSync('.local',{recursive:true,mode:0o700})
  const path='.local/beta-backup-'+date.replaceAll(':','-')+'.json'
  writeFileSync(path,JSON.stringify({format:'doksana-beta-backup-v1',created_at:date,nonce:nonce.toString('base64url'),tag:cipher.getAuthTag().toString('base64url'),sha256:createHash('sha256').update(dump).digest('hex'),data:encrypted.toString('base64url')})+'\n',{mode:0o600,flag:'wx'})
  console.log('Şifreli uygulama yedeği:',path)
}
if(flags.includes('--apply')){
  const output=sql(migrationsSql(loadMigrations()))
  console.log(output.split('\n').filter(line=>/^(Uygulandı|Önceden uygulanmış): [a-z0-9_.]+$/.test(line)).join('\n'))
  console.log('Kayıtlı migration sayısı:',sql('select count(*)from doksana_migrations.applied;'))
}else console.log('Şema değiştirilmedi. Kurulum için açık --apply; yalnız yedek için --backup kullanılır.')

if(flags.includes('--seed-demo')){
  const beta=parseEnv(readFileSync('.dev.vars.beta','utf8'))
  if(beta.BETA_MODE!=='closed'||beta.SUPABASE_URL!==values.SUPABASE_URL)throw new Error('Aynı projede kapalı beta ayarı gerekli.')
  sql(betaDemoSql());console.log('Dün/bugün/yarın için 5 sentetik soru kuruldu; gerçek yayın/sıralama verisi değildir.')
}
