import{it,expect}from'vitest'
import{runtimeSecrets,verifyDeploymentBuild}from'./deployment'
const build={name:'doksana',workers_dev:false,preview_urls:false,assets:{binding:'ASSETS',run_worker_first:['/api','/api/*']},routes:[{pattern:'doksana.app',custom_domain:true}],vars:{DB_SIZE_WARNING_BYTES:'400000000'}}
it('yalnız doksana Worker ve doksana.app hedefi dağıtılabilir',()=>{
  expect(()=>verifyDeploymentBuild(build)).not.toThrow()
  for(const change of [{name:'doksana-beta'},{workers_dev:true},{preview_urls:true},{routes:[{pattern:'other.app',custom_domain:true}]},{routes:[]},{vars:{LOCAL_PROTOTYPE:'true'}},{vars:{BETA_MODE:'closed'}}])expect(()=>verifyDeploymentBuild({...build,...change})).toThrow()
})
it('DB parolası, yedek anahtarı ve yerel bayrak Worker sırrına yüklenmez',()=>{
  const env=Object.fromEntries(['APP_ORIGIN','SUPABASE_URL','AUTH_PUBLISHABLE_KEY','DATABASE_RPC_URL','DATABASE_SERVICE_KEY','AUTH_ADMIN_KEY','SESSION_ENCRYPTION_KEY','RATE_LIMIT_SECRET'].map(key=>[key,'TEST_ONLY_'+key]))
  const result=runtimeSecrets({...env,DATABASE_URL:'NEVER_UPLOAD_DATABASE_PASSWORD',BACKUP_ENCRYPTION_KEY:'NEVER_UPLOAD_BACKUP_KEY',LOCAL_PROTOTYPE:'true'})
  expect(result).not.toHaveProperty('DATABASE_URL');expect(result).not.toHaveProperty('BACKUP_ENCRYPTION_KEY');expect(result).not.toHaveProperty('LOCAL_PROTOTYPE')
  expect(Object.keys(result)).toHaveLength(8)
})
