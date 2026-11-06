import { mkdirSync, writeFileSync } from 'node:fs'
import { it, expect } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import { randomToken } from '../../worker/credentials'
import app from '../../worker/index'
import { parseGameState, parseAnswerResult } from '../../shared/game'

it('yalıtılmış ortamda 100 oyuncu beş soruyu tek resmî sonuçla tamamlar',async()=>{
  const game=await createLocalGame()
  const env={DATABASE_RPC_URL:game.rpcUrl,DATABASE_SERVICE_KEY:game.serviceKey,LOCAL_PROTOTYPE:'true',RATE_LIMIT_SECRET:randomToken()}
  const origin='http://127.0.0.1:5173',players=100,concurrency=10
  const samples:Record<string,number[]>={},statuses:Record<string,number>={}
  const failures:Record<string,number>={}
  let next=0,completed=0,replays=0
  const started=performance.now()
  try {
    async function play(){
      let cookie=''
      async function request(path:string,kind:string,body?:object){
        const time=performance.now()
        const response=await app.request(origin+path,{method:body===undefined?'GET':'POST',headers:{Origin:origin,Cookie:cookie,...(body?{'Content-Type':'application/json'}:{})},...(body?{body:JSON.stringify(body)}:{})},env)
        const elapsed=performance.now()-time
        ;(samples[kind]??=[]).push(elapsed)
        statuses[String(response.status)]=(statuses[String(response.status)]??0)+1
        const session=response.headers.getSetCookie().find(v=>v.startsWith('doksana_guest='))
        if(session)cookie=session.split(';')[0]
        if(!response.ok)throw new Error(`HTTP_${response.status}`)
        return response.json() as Promise<unknown>
      }
      const opened=parseGameState(await request('/api/turlar','tur_aç',{}))
      const path=`/api/turlar/${opened.id}`
      for(const [index,answer]of ['Arda Güler','Rüştü Reçber','İlhan Mansız','Arda Turan','Arda Güler'].entries()){
        const position=index+1
        const active=parseGameState(await request(`${path}/sorular/${position}/baslat`,'soru_başlat',{}))
        const resumed=parseGameState(await request(path,'devam'))
        if(resumed.questions[index].deadline!==active.questions[index].deadline)throw new Error('SÜRE_DEĞİŞTİ')
        const wrong=parseAnswerResult(await request(`${path}/cevaplar`,'yanlış_cevap',{answer:'Sentetik yanlış deneme',position,requestId:crypto.randomUUID()}))
        if(wrong.outcome!=='wrong')throw new Error('YANLIŞ_KABUL_EDİLDİ')
        const body={answer,position,requestId:crypto.randomUUID()}
        const goal=parseAnswerResult(await request(`${path}/cevaplar`,'doğru_cevap',body))
        if(goal.state.total_points!==position*100)throw new Error('PUAN_FARKI')
        if(position===1){
          const replay=parseAnswerResult(await request(`${path}/cevaplar`,'tekrar',body))
          if(!replay.duplicate||replay.state.total_points!==100)throw new Error('ÇİFT_ETKİ')
          replays++
        }
      }
      const result=parseGameState(await request(`${path}/sonuc`,'sonuç'))
      if(result.status!=='completed'||result.total_points!==500)throw new Error('SONUÇ_EKSİK')
      completed++
    }
    await Promise.all(Array.from({length:concurrency},async()=>{
      while(next<players){next++;try{await play()}catch(error){const code=error instanceof Error&&/^(HTTP_\d{3}|SÜRE_DEĞİŞTİ|YANLIŞ_KABUL_EDİLDİ|PUAN_FARKI|ÇİFT_ETKİ|SONUÇ_EKSİK)$/.test(error.message)?error.message:'İŞLEM_HATASI';failures[code]=(failures[code]??0)+1}}
    }))
    const metrics=Object.fromEntries(Object.entries(samples).map(([kind,values])=>{
      values.sort((a,b)=>a-b)
      const percentile=(p:number)=>Math.round(values[Math.max(0,Math.ceil(values.length*p)-1)]*100)/100
      return[kind,{requests:values.length,p50_ms:percentile(.5),p95_ms:percentile(.95),max_ms:percentile(1)}]
    }))
    const official=Number(game.db.sql('select count(*)from doksana_game.official_results where total_points=500;'))
    const report={checked_at:new Date().toISOString(),environment:'Yalıtılmış yerel Node/Hono → PostgREST → PostgreSQL; Cloudflare CPU/üretim ağı ölçümü değildir.',players,concurrency,completed,replays,official_results_500:official,duration_ms:Math.round(performance.now()-started),statuses,failures,metrics}
    mkdirSync('.local',{recursive:true,mode:0o700});writeFileSync('.local/beta-yuk-raporu.json',JSON.stringify(report,null,2)+'\n',{mode:0o600})
    console.log(JSON.stringify(report))
    expect(failures).toEqual({});expect(completed).toBe(players);expect(replays).toBe(players);expect(official).toBe(players)
  } finally {game.close()}
},180000)
