const keys=['APP_ORIGIN','SUPABASE_URL','AUTH_PUBLISHABLE_KEY','DATABASE_RPC_URL','DATABASE_SERVICE_KEY','AUTH_ADMIN_KEY','SESSION_ENCRYPTION_KEY','RATE_LIMIT_SECRET','BETA_INVITE_CODE','BETA_COOKIE_KEY']as const
export function runtimeSecrets(env:Record<string,string|undefined>){
  const result:Record<string,string>={}
  for(const key of keys){const value=env[key];if(!value)throw new Error('Beta sunucu ayarı eksik: '+key);result[key]=value}
  return result
}
export function verifyBetaBuild(value:unknown){
  const object=(v:unknown)=>{if(!v||typeof v!=='object'||Array.isArray(v))throw new Error('Beta derleme ayarı geçersiz.');return v as Record<string,unknown>}
  const config=object(value),assets=object(config.assets),vars=object(config.vars)
  if(config.name!=='doksana-beta'||config.workers_dev!==true||config.preview_urls!==false||assets.binding!=='ASSETS'||assets.run_worker_first!==true||vars.BETA_MODE!=='closed'||'LOCAL_PROTOTYPE'in vars||keys.some(key=>key in vars))throw new Error('Derleme kapalı beta hedefiyle eşleşmiyor; dağıtım durduruldu.')
}
