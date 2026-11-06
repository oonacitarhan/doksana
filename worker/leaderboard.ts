import{Hono}from'hono'
import type{Context}from'hono'
import{GameError,input,rpc,type GameEnv}from'./http'
import{accountIdentity}from'./session'
import{validDay}from'../shared/day'
import{parseLeaderboard,parseMyRank,parseProfile}from'../shared/leaderboard'
async function account(c:Context<GameEnv>){
  const hash=await accountIdentity(c)
  if(!hash)throw new GameError(401,'Google ile giriş yapın.')
  return hash
}
function day(c:Context<GameEnv>){
  const query=new URL(c.req.url).searchParams,value=query.get('day')
  if([...query.keys()].some(key=>key!=='day')||query.getAll('day').length>1||value!==null&&!validDay(value))throw new GameError(400,'Sıralama tarihi geçersiz.')
  return value
}
const leaderboard=new Hono<GameEnv>()
leaderboard.get('/profil',async c=>c.json(parseProfile(await rpc(c,'doksana_profile',{p_hash:await account(c)}))))
leaderboard.post('/profil/takma-ad',async c=>{
  const p_hash=await account(c),body=await input(c,['nickname'])
  if(typeof body.nickname!=='string'||body.nickname.length>120)throw new GameError(400,'Takma ad gerekli.')
  try{return c.json(parseProfile(await rpc(c,'doksana_set_nickname',{p_hash,p_nickname:body.nickname})))}
  catch(error){
    if(error instanceof GameError&&error.status===409)throw new GameError(409,'Bu takma ad kullanılıyor. Başka bir ad seçin.')
    if(error instanceof GameError&&error.status===400)throw new GameError(400,'Takma ad 3–24 karakter olmalı; Türkçe harf, rakam ve alt çizgi kullanılabilir.')
    throw error
  }
})
leaderboard.get('/siralama',async c=>c.json(parseLeaderboard(await rpc(c,'doksana_leaderboard',{p_day:day(c)}))))
leaderboard.get('/siralama/ben',async c=>c.json(parseMyRank(await rpc(c,'doksana_my_rank',{p_hash:await account(c),p_day:day(c)}))))
export default leaderboard
