import type { Context, Next } from 'hono'
import { getCookie, setCookie } from 'hono/cookie'
import { local, rpc, GameError, type GameEnv } from './http'
import { cookieName, clearCookie, tokenPattern } from './guest'
import { randomToken } from './credentials'
import { rateBucket } from './rate-limit'
import { isRecord } from '../shared/game'
const lifetime=7*86400
const bytes=(value:string)=>new TextEncoder().encode(value)
const encode=(value:ArrayBuffer)=>btoa(String.fromCharCode(...new Uint8Array(value))).replaceAll('+','-').replaceAll('/','_').replace(/=+$/,'')
const decode=(value:string)=>Uint8Array.from(atob(value.replaceAll('-','+').replaceAll('_','/')),c=>c.charCodeAt(0))
function page(c:Context<GameEnv>,status:200|400|403|429|503=200,allowed=false){
  c.header('Content-Security-Policy',"default-src 'none'; style-src 'unsafe-inline'; form-action 'self'; base-uri 'none'; frame-ancestors 'none'")
  c.header('X-Robots-Tag','noindex, nofollow, noarchive')
  const message=status===503?'Beta bağlantısı henüz hazır değil.':status===429?'Çok fazla deneme. Biraz sonra yeniden dene.':status!==200?'Davet kodu doğrulanamadı.':''
  return c.html(`<!doctype html><html lang="tr"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex,nofollow"><title>Doksana · Kapalı beta</title><style>*{box-sizing:border-box}body{margin:0;min-height:100vh;display:grid;place-items:center;background:radial-gradient(ellipse at 50% 75%,#123344,#0b1420 70%);color:#f3f4f6;font:16px/1.65 system-ui;padding:24px}main{width:min(100%,430px)}.brand{font-size:36px;font-weight:800;letter-spacing:-2px}.brand span{color:#f05e61}h1{font-size:36px;line-height:1.1}p{color:#c2d2dd}label{display:block}input,button,a{font:inherit}input{width:100%;min-height:48px;background:#0b1420;border:1px solid #718598;border-radius:8px;color:inherit;padding:12px;margin:8px 0 16px}button{min-height:48px;padding:12px 20px;border:0;border-radius:8px;background:#ffd166;color:#0b1420;font-weight:700;cursor:pointer}a{color:#ffd166}small{display:block;margin-top:28px;color:#97acba}</style><main><div class="brand">doksana<span>.</span></div><h1>Kapalı beta.</h1>${message?`<p role="alert">${message}</p>`:''}${allowed?'<p>Bu tarayıcının beta erişimi açık. Misafir veya Google hesabınla oynayabilirsin.</p><p><a href="/">Günlük maça dön →</a></p><form action="/beta/cikis" method="post"><button>Bu tarayıcıda beta erişimini kapat</button></form>':status===503?'<p>Lütfen daha sonra yeniden dene.</p>':'<p>Doksana şu anda üç kişilik denemede. Sana verilen davet koduyla devam et.</p><form action="/beta" method="post"><label for="code">Beta davet kodu</label><input id="code" name="code" type="password" autocomplete="off" autocapitalize="none" spellcheck="false" required minlength="43" maxlength="43"><button type="submit">Betaya gir</button></form><small>Bu kod hesap girişi değildir. İçeride misafir ve Google akışlarını deneyebilirsin. Erişim bu tarayıcıda en fazla 7 gün sürer.</small>'}</main></html>`,status)
}
export async function betaGate(c:Context<GameEnv>,next:Next){
  const mode=c.env?.BETA_MODE
  if(!mode||mode==='off'||c.req.path==='/api/health')return next()
  const code=c.env.BETA_INVITE_CODE,key=c.env.BETA_COOKIE_KEY,origin=c.env.APP_ORIGIN
  if(mode!=='closed'||!code||!key||!tokenPattern.test(code)||!tokenPattern.test(key)||code===key||key===c.env.SESSION_ENCRYPTION_KEY||key===c.env.RATE_LIMIT_SECRET
    ||origin!==new URL(c.req.url).origin||new URL(c.req.url).protocol!=='https:'&&!local(c))return page(c,503)
  if(c.req.path==='/beta'&&new URL(c.req.url).search)return c.redirect('/beta',303)
  const hmac=await crypto.subtle.importKey('raw',decode(key),{name:'HMAC',hash:'SHA-256'},false,['sign','verify'])
  const codeTag=await crypto.subtle.sign('HMAC',hmac,bytes(`invite:v1:${code}`))
  const message=(expires:string,nonce:string)=>bytes(`beta:v1:${origin}:${encode(codeTag)}:${expires}:${nonce}`)
  const token=getCookie(c,cookieName(c,'beta'))
  let allowed=false
  if(token){
    const [version,expires,nonce,signature,extra]=token.split('.')
    if(version==='v1'&&!extra&&/^\d{10}$/.test(expires??'')&&tokenPattern.test(nonce??'')&&tokenPattern.test(signature??'')
      &&Number(expires)>Date.now()/1000&&Number(expires)<=Date.now()/1000+lifetime){
      try{allowed=await crypto.subtle.verify('HMAC',hmac,decode(signature),message(expires,nonce))}catch{ /* Bozuk izin reddedilir. */ }
    }
  }
  if(c.req.path==='/beta/cikis'&&c.req.method==='POST'){clearCookie(c,'beta');return c.redirect('/beta',303)}
  if(c.req.path==='/beta'&&c.req.method==='POST'){
    if(c.req.header('Content-Type')?.split(';')[0].trim()!=='application/x-www-form-urlencoded')return page(c,400)
    const fields=new URLSearchParams(await c.req.text())
    if(fields.getAll('code').length!==1||[...fields.keys()].some(k=>k!=='code'))return page(c,400)
    const address=local(c)?'local':c.req.header('CF-Connecting-IP')
    if(!address||address.length>45||!local(c)&&!/^[a-fA-F0-9:.]+$/.test(address)||c.req.header('CF-Worker'))throw new GameError(403,'İstek kaynağı doğrulanamadı.')
    const bucket=await rateBucket(c,'beta',address)
    if(!bucket)throw new GameError(503,'Beta istek denetimi hazır değil.')
    const limit=await rpc(c,'doksana_rate_check',{p_bucket:bucket,p_scope:'beta'})
    if(!isRecord(limit)||typeof limit.allowed!=='boolean'||!Number.isSafeInteger(limit.retry_after)||(limit.retry_after as number)<0)throw new GameError(503,'Beta istek denetimi tamamlanamadı.')
    if(!limit.allowed){c.header('Retry-After',String(Math.max(1,limit.retry_after as number)));return page(c,429)}
    const input=fields.get('code')!.trim()
    if(!tokenPattern.test(input)||!await crypto.subtle.verify('HMAC',hmac,codeTag,bytes(`invite:v1:${input}`)))return page(c,403)
    const expires=String(Math.floor(Date.now()/1000)+lifetime),nonce=randomToken()
    const signature=encode(await crypto.subtle.sign('HMAC',hmac,message(expires,nonce)))
    setCookie(c,cookieName(c,'beta'),`v1.${expires}.${nonce}.${signature}`,{httpOnly:true,secure:!local(c),sameSite:'Lax',path:'/',maxAge:lifetime})
    return c.redirect('/',303)
  }
  if(c.req.path==='/beta'&&c.req.method==='GET')return page(c,200,allowed)
  if(!allowed)return c.req.path.startsWith('/api/')?c.json({error:'Kapalı beta erişimi gerekli.'},403):page(c)
  await next()
}
