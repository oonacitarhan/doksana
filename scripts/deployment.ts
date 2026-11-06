const keys=['APP_ORIGIN','SUPABASE_URL','AUTH_PUBLISHABLE_KEY','DATABASE_RPC_URL','DATABASE_SERVICE_KEY','AUTH_ADMIN_KEY','SESSION_ENCRYPTION_KEY','RATE_LIMIT_SECRET']as const
export function runtimeSecrets(env:Record<string,string|undefined>){
  const result:Record<string,string>={}
  for(const key of keys){const value=env[key];if(!value)throw new Error('Sunucu ayarı eksik: '+key);result[key]=value}
  return result
}
export function verifyDeploymentBuild(value:unknown){
  const object=(v:unknown)=>{if(!v||typeof v!=='object'||Array.isArray(v))throw new Error('Dağıtım derleme ayarı geçersiz.');return v as Record<string,unknown>}
  const config=object(value),assets=object(config.assets),vars=object(config.vars)
  const routes=config.routes
  const domain=Array.isArray(routes)&&routes.length===1?object(routes[0]):null
  if(config.name!=='doksana'||config.workers_dev!==false||config.preview_urls!==false||assets.binding!=='ASSETS'||!domain||domain.pattern!=='doksana.app'||domain.custom_domain!==true||'LOCAL_PROTOTYPE'in vars||Object.keys(vars).some(key=>key.startsWith('BETA_'))||keys.some(key=>key in vars))throw new Error('Derleme doksana.app hedefiyle eşleşmiyor; dağıtım durduruldu.')
}
