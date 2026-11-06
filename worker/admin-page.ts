import type {Context} from 'hono'
import {accountIdentity} from './session'
import {rpc,GameError,type GameEnv} from './http'
export async function adminPage(c:Context<GameEnv>){
 const missing=()=>c.html('<!doctype html><html lang="tr"><meta charset="utf-8"><title>404 Not Found</title><h1>404 Not Found</h1></html>',404)
 try{
  const owner=await accountIdentity(c)
  if(!owner)return missing()
  const status=await rpc(c,'doksana_admin_read',{p_hash:owner,p_view:'status',p_id:null,p_cursor:null})
  if(!status||typeof status!=='object'||!('admin'in status)||status.admin!==true)throw new GameError(503,'Yönetici doğrulaması tamamlanamadı.')
 }catch(error){if(error instanceof GameError&&[401,403].includes(error.status))return missing();throw error}
 if(!c.env.ASSETS)throw new GameError(503,'Yönetim sayfası hazır değil.')
 const response=await c.env.ASSETS.fetch(c.req.raw)
 c.header('Referrer-Policy','same-origin')
 c.header('Content-Security-Policy',response.headers.get('Content-Security-Policy')??"default-src 'none'")
 const headers=new Headers(response.headers)
 for(const [key,value]of c.res.headers)headers.set(key,value)
 headers.set('Cache-Control','no-store');headers.set('Referrer-Policy','same-origin')
 headers.set('Content-Security-Policy',response.headers.get('Content-Security-Policy')??"default-src 'none'")
 headers.set('X-Robots-Tag','noindex, nofollow')
 return new Response(response.body,{status:response.status,headers})
}
