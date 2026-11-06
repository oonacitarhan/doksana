import { readFileSync, writeFileSync, mkdirSync, chmodSync, readdirSync } from 'node:fs'
import { join } from 'node:path'
import { spawnSync } from 'node:child_process'
import { parseEnv } from 'node:util'
import { checkBetaConnections } from './beta-settings.ts'
import { runtimeSecrets, verifyBetaBuild } from './beta-deployment.ts'
const flags=process.argv.slice(2)
if(flags.some(flag=>flag!=='--apply'))throw new Error('Geçersiz dağıtım komutu.')
const apply=flags.includes('--apply'),base=parseEnv(readFileSync('.dev.vars','utf8')),beta=parseEnv(readFileSync('.dev.vars.beta','utf8'))
const checks=checkBetaConnections({...beta,DATABASE_URL:base.DATABASE_URL})
for(const check of checks)if(!check.ok)console.error('EKSİK · '+check.label)
if(checks.some(check=>!check.ok))throw new Error('Beta bağlantı ön kontrolü geçmedi.')
if(!/^[a-f0-9]{32}$/.test(beta.CLOUDFLARE_ACCOUNT_ID??''))throw new Error('Doğrulanmış Cloudflare hedef hesabı gerekli.')
if(apply&&spawnSync('git',['status','--porcelain'],{encoding:'utf8'}).stdout.trim())throw new Error('Dağıtım kaynağı önce doğrulanıp commit edilmeli.')
const secrets=runtimeSecrets(beta)
const run=(args:string[],env:NodeJS.ProcessEnv)=>{
  const result=spawnSync(process.execPath,args,{encoding:'utf8',env,timeout:180000,maxBuffer:8*1024*1024})
  let log=(result.stdout??'')+(result.stderr??'')
  for(const value of [...Object.values(secrets),base.DATABASE_URL,base.BACKUP_ENCRYPTION_KEY,beta.CLOUDFLARE_ACCOUNT_ID])if(value)log=log.replaceAll(value,'[gizli]')
  console.log(log)
  if(result.error||result.status!==0)throw new Error('Beta derleme/dağıtım komutu başarısız.')
}
run(['node_modules/vite/bin/vite.js','build'],{...process.env,CLOUDFLARE_ENV:'beta',WRANGLER_SEND_METRICS:'false'})
verifyBetaBuild(JSON.parse(readFileSync('dist/worker/wrangler.json','utf8')))
const files=(directory:string):string[]=>readdirSync(directory,{withFileTypes:true}).flatMap(item=>item.isDirectory()?files(join(directory,item.name)):[join(directory,item.name)])
for(const file of files('dist/client')){
  const content=readFileSync(file)
  for(const [key,value]of Object.entries(secrets))if(!key.endsWith('_URL')&&key!=='APP_ORIGIN'&&content.includes(Buffer.from(value)))throw new Error('İstemci paketinde sunucu sırrı bulundu; dağıtım durduruldu.')
}
mkdirSync('.local',{recursive:true,mode:0o700})
const path='.local/beta-runtime-secrets.json'
writeFileSync(path,JSON.stringify(secrets),{mode:0o600});chmodSync(path,0o600)
run(['node_modules/wrangler/bin/wrangler.js','deploy','--config','dist/worker/wrangler.json','--secrets-file',path,...(apply?[]:['--dry-run'])],{...process.env,CLOUDFLARE_ACCOUNT_ID:beta.CLOUDFLARE_ACCOUNT_ID,WRANGLER_SEND_METRICS:'false'})
if(apply){
  const sha=spawnSync('git',['rev-parse','HEAD'],{encoding:'utf8'}).stdout.trim()
  writeFileSync('.local/beta-deployment.json',JSON.stringify({url:beta.APP_ORIGIN,worker:'doksana-beta',git_sha:sha,deployed_at:new Date().toISOString()},null,2)+'\n',{mode:0o600})
  console.log('Kapalı beta dağıtımı tamamlandı; gerçek HTTP ve cihaz kabulü ayrıca doğrulanmalı.')
}else console.log('Yalnız dry-run tamamlandı. Gerçek dağıtım için --apply kullanılır.')
