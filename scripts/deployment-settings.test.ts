import { it, expect } from 'vitest'
import { checkDeploymentConnections } from './deployment-settings'
const ref='aaaaaaaaaaaaaaaaaaaa'
const settings={APP_ORIGIN:'https://doksana.app',SUPABASE_URL:`https://${ref}.supabase.co`,DATABASE_RPC_URL:`https://${ref}.supabase.co/rest/v1/rpc`,AUTH_PUBLISHABLE_KEY:'sb_publishable_test_'+ 'p'.repeat(32),DATABASE_SERVICE_KEY:'sb_secret_test_'+'d'.repeat(32),AUTH_ADMIN_KEY:'sb_secret_test_'+'a'.repeat(32),SESSION_ENCRYPTION_KEY:'s'.repeat(43),RATE_LIMIT_SECRET:'r'.repeat(43),DATABASE_URL:`postgresql://postgres.${ref}:TEST_ONLY_PASSWORD@aws-0-eu-central-1.pooler.supabase.com:5432/postgres?sslmode=require`}
it('uyumlu HTTPS proje ve TLS oturum bağlantısını kabul eder; sırları rapora taşımaz',()=>{
  const checks=checkDeploymentConnections(settings)
  expect(checks.every(c=>c.ok)).toBe(true)
  expect(JSON.stringify(checks)).not.toMatch(/TEST_ONLY_PASSWORD|sb_secret|aaaaaaaaaaaaaaaaaaaa/)
})
it('yerel prototip, çapraz proje ve tekrar kullanılan şifreleme anahtarı dağıtım bağlantısı sayılmaz',()=>{
  const checks=checkDeploymentConnections({...settings,LOCAL_PROTOTYPE:'true',APP_ORIGIN:'http://127.0.0.1:5173',DATABASE_RPC_URL:'https://other.supabase.co/rest/v1/rpc',RATE_LIMIT_SECRET:settings.SESSION_ENCRYPTION_KEY})
  for(const id of ['origin','prototype','rpc','rate'])expect(checks.find(c=>c.id===id)?.ok).toBe(false)
})
it('yanlış proje DB’si, işlem havuzu ve TLS kapalı bağlantı reddedilir; eksik ayar hata fırlatmaz',()=>{
  for(const url of [settings.DATABASE_URL.replace(`postgres.${ref}`,'postgres.other'),settings.DATABASE_URL.replace(':5432',':6543'),settings.DATABASE_URL.replace('sslmode=require','sslmode=disable'),settings.DATABASE_URL+'&sslmode=disable',settings.DATABASE_URL+'&host=other.example'])
    expect(checkDeploymentConnections({...settings,DATABASE_URL:url}).find(c=>c.id==='database')?.ok).toBe(false)
  expect(checkDeploymentConnections({}).every(c=>typeof c.ok==='boolean')).toBe(true)
  expect(checkDeploymentConnections({...settings,AUTH_ADMIN_KEY:undefined}).find(c=>c.id==='secrets')?.ok).toBe(false)
})
