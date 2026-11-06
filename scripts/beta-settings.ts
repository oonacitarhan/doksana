type Settings=Record<string,string|undefined>
type Check={id:string;label:string;ok:boolean}
function httpsOrigin(value:string|undefined){
  try {const url=new URL(value??'');return url.protocol==='https:'&&url.pathname==='/'&&!url.search&&!url.hash&&!url.username&&!url.password&&!['localhost','127.0.0.1','[::1]'].includes(url.hostname)?url:null}catch{return null}
}
export function checkBetaConnections(env:Settings):Check[]{
  const origin=httpsOrigin(env.APP_ORIGIN),provider=httpsOrigin(env.SUPABASE_URL)
  const ref=provider&&/^([a-z]{20})\.supabase\.co$/.exec(provider.hostname)?.[1]
  let database=false
  try {
    const url=new URL(env.DATABASE_URL??'')
    const direct=url.hostname===`db.${ref}.supabase.co`&&url.username==='postgres'
    const pooler=/^aws-[0-9]+-[a-z0-9-]+\.pooler\.supabase\.com$/.test(url.hostname)&&url.username===`postgres.${ref}`
    database=Boolean(ref&&['postgres:','postgresql:'].includes(url.protocol)&&(direct||pooler)&&(!url.port||url.port==='5432')&&url.pathname==='/postgres'&&url.password&&!url.hash&&url.searchParams.getAll('sslmode').length===1&&[...url.searchParams.keys()].every(key=>['sslmode','sslrootcert','application_name','connect_timeout'].includes(key))&&['require','verify-ca','verify-full'].includes(url.searchParams.get('sslmode')??''))
  }catch{ /* Eksik/geçersiz bağlantı, sır içermeyen bir başarısız kontrol olur. */ }
  const session=Boolean(env.SESSION_ENCRYPTION_KEY&&/^[A-Za-z0-9_-]{43}$/.test(env.SESSION_ENCRYPTION_KEY))
  const rate=Boolean(env.RATE_LIMIT_SECRET&&/^[A-Za-z0-9_-]{43,}$/.test(env.RATE_LIMIT_SECRET)&&env.RATE_LIMIT_SECRET!==env.SESSION_ENCRYPTION_KEY)
  return[
    {id:'beta',label:'Kapalı beta modu ve birbirinden farklı davet/izin anahtarları hazır',ok:env.BETA_MODE==='closed'&&Boolean(env.BETA_INVITE_CODE&&/^[A-Za-z0-9_-]{43}$/.test(env.BETA_INVITE_CODE)&&env.BETA_COOKIE_KEY&&/^[A-Za-z0-9_-]{43}$/.test(env.BETA_COOKIE_KEY)&&![env.BETA_INVITE_CODE,env.SESSION_ENCRYPTION_KEY,env.RATE_LIMIT_SECRET].includes(env.BETA_COOKIE_KEY))},
    {id:'origin',label:'Beta uygulama kökeni HTTPS ve dış erişime uygun',ok:Boolean(origin)},
    {id:'prototype',label:'Yerel prototip istisnası kapalı',ok:!env.LOCAL_PROTOTYPE||env.LOCAL_PROTOTYPE==='false'},
    {id:'provider',label:'Supabase proje adresi geçerli',ok:Boolean(ref)},
    {id:'rpc',label:'Oyun RPC’si aynı Supabase projesinde',ok:Boolean(provider&&env.DATABASE_RPC_URL===`${provider.origin}/rest/v1/rpc`)},
    {id:'secrets',label:'Auth/DB sunucu anahtarları mevcut',ok:['AUTH_PUBLISHABLE_KEY','DATABASE_SERVICE_KEY','AUTH_ADMIN_KEY'].every(key=>(env[key]?.length??0)>=32)},
    {id:'session',label:'Oturum şifreleme anahtarı geçerli biçimde',ok:session},
    {id:'rate',label:'İstek anahtarı mevcut ve oturum anahtarından farklı',ok:rate},
    {id:'database',label:'Migration bağlantısı aynı proje için TLS direct/session bağlantısı',ok:database},
  ]
}
