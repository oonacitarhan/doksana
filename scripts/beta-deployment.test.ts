import{it,expect}from'vitest'
import{runtimeSecrets,verifyBetaBuild}from'./beta-deployment'
const build={name:'doksana-beta',workers_dev:true,preview_urls:false,assets:{binding:'ASSETS',run_worker_first:true},vars:{BETA_MODE:'closed'}}
it('yalnız kapalı beta ve bütün statik yolların denetimli olduğu derleme dağıtılabilir',()=>{
  expect(()=>verifyBetaBuild(build)).not.toThrow()
  for(const change of [{name:'doksana'},{preview_urls:true},{vars:{BETA_MODE:'off'}},{assets:{binding:'ASSETS',run_worker_first:false}},{vars:{BETA_MODE:'closed',LOCAL_PROTOTYPE:'true'}}])expect(()=>verifyBetaBuild({...build,...change})).toThrow()
})
it('DB parolası, yedek anahtarı ve yerel bayrak Worker sırrına yüklenmez',()=>{
  const env=Object.fromEntries(['APP_ORIGIN','SUPABASE_URL','AUTH_PUBLISHABLE_KEY','DATABASE_RPC_URL','DATABASE_SERVICE_KEY','AUTH_ADMIN_KEY','SESSION_ENCRYPTION_KEY','RATE_LIMIT_SECRET','BETA_INVITE_CODE','BETA_COOKIE_KEY'].map(key=>[key,'TEST_ONLY_'+key]))
  const result=runtimeSecrets({...env,DATABASE_URL:'NEVER_UPLOAD_DATABASE_PASSWORD',BACKUP_ENCRYPTION_KEY:'NEVER_UPLOAD_BACKUP_KEY',LOCAL_PROTOTYPE:'true'})
  expect(result).not.toHaveProperty('DATABASE_URL');expect(result).not.toHaveProperty('BACKUP_ENCRYPTION_KEY');expect(result).not.toHaveProperty('LOCAL_PROTOTYPE')
  expect(Object.keys(result)).toHaveLength(10)
})
