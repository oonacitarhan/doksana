import { chmodSync, existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { spawnSync } from 'node:child_process'
import { parseEnv } from 'node:util'
import { loadMigrations } from './hosted-migrations.ts'
import { captureBackup, checkHistory, decryptBackup, encryptBackup, httpsMigrationsSql, managementQuery } from './hosted-https.ts'
import { verifyInTemporaryDatabase } from './hosted-backup.ts'

async function main() {
  const args = process.argv.slice(2)
  const verify = args[0] === '--verify-backup' && args.length === 2
  if (!verify && args.some(flag => !['--apply','--backup'].includes(flag))) throw new Error('Geçersiz HTTPS DB komutu.')
  const local = existsSync('.dev.vars') ? parseEnv(readFileSync('.dev.vars','utf8')) : {}
  const production = existsSync('.dev.vars.production') ? parseEnv(readFileSync('.dev.vars.production','utf8')) : {}
  const values = {...local,...production,...process.env}
  const key = values.BACKUP_ENCRYPTION_KEY
  if (verify) {
    if (!key) throw new Error('BACKUP_ENCRYPTION_KEY gerekli.')
    const backup = decryptBackup(readFileSync(args[1],'utf8'),key)
    await verifyInTemporaryDatabase(backup)
    console.log('Şifreli yedek PG17 üzerinde geri yüklendi; şema, veri, sequence ve anonim erişim denetimi geçti.')
    return
  }
  const match = /^https:\/\/([a-z]{20})\.supabase\.co\/?$/.exec(values.SUPABASE_URL ?? '')
  if (!match || !values.SUPABASE_ACCESS_TOKEN) throw new Error('SUPABASE_URL ve SUPABASE_ACCESS_TOKEN gerekli.')
  const project=match[1], query=managementQuery(project,values.SUPABASE_ACCESS_TOKEN)
  const state=await query("select current_setting('server_version_num')::integer/10000 as server_major,to_regclass('doksana_migrations.applied') is not null as ledger_exists",true)
  if (state[0]?.server_major !== 17 || !state[0]?.ledger_exists) throw new Error('PG17 ve mevcut migration kaydı gerekli; ilk kurulum için ayrı hazırlık gerekir.')
  const items=loadMigrations()
  const history=await query('select filename,checksum from doksana_migrations.applied order by filename',true) as { filename:string;checksum:string }[]
  const pending=checkHistory(items,history)
  console.log('DB/depo migration sayısı:',history.length,'/',items.length,'· bekleyen:',pending.length)
  const apply=args.includes('--apply')
  if (apply) {
    const git=spawnSync('git',['status','--porcelain'],{encoding:'utf8'})
    if(git.error || git.status !== 0 || git.stdout.trim()) throw new Error('Canlı migration kaynağı önce doğrulanıp commit edilmeli.')
  }
  if(args.includes('--backup') || (apply && pending.length)) {
    if (!key) throw new Error('Kalıcı BACKUP_ENCRYPTION_KEY gerekli; otomatik yeni anahtar üretilmez.')
    const backup=await captureBackup(query,items,project)
    const encrypted=encryptBackup(backup,key)
    mkdirSync('.local',{recursive:true,mode:0o700})
    const path='.local/https-backup-'+backup.created_at.replaceAll(':','-')+'.json'
    writeFileSync(path,encrypted,{flag:'wx',mode:0o600});chmodSync(path,0o600)
    console.log('Şifreli uygulama yedeği:',path)
    // Diskteki gerçek artefakt çözülüp temiz DB'ye yüklenir; bellekteki kopya ile yetinilmez.
    await verifyInTemporaryDatabase(decryptBackup(readFileSync(path,'utf8'),key))
    console.log('Yedeğin PG17 geri yükleme provası geçti.')
    if(apply) {
      const latest=await query('select filename,checksum from doksana_migrations.applied order by filename',true) as {filename:string;checksum:string}[]
      checkHistory(backup.migrations,latest)
      if(latest.length !== backup.migrations.length) throw new Error('Yedekten sonra migration geçmişi değişti; yeniden yedek gerekli.')
      await query(httpsMigrationsSql(items),false)
      const after=await query('select filename,checksum from doksana_migrations.applied order by filename',true) as {filename:string;checksum:string}[]
      if(checkHistory(items,after).length) throw new Error('Migration sonrası kayıt eksik; sonuç doğrulanamadı.')
      console.log('HTTPS migration transaction tamamlandı ve checksum kayıtları doğrulandı.')
    }
  } else if(apply) console.log('Bekleyen migration yok; canlı DB’ye yazılmadı.')
  if(!apply) console.log('Canlı DB değiştirilmedi. Uygulama için açık --apply gerekir.')
}

main().catch(error => { console.error(error instanceof Error ? error.message : 'HTTPS DB işlemi tamamlanamadı.');process.exitCode=1 })
