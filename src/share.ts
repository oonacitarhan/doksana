import { parseGameState } from '../shared/game'
import type { GameState } from '../shared/game'
import { goalTarget } from './penalty'
export interface ShareShot { position: number; points: number; x: number | null; y: number | null; region: string }
export interface ShareModel { total: number; dateLabel: string; label: string; streakText: string | null; text: string; url: string; filename: string; shots: ShareShot[] }
export function shareModel(value: GameState, address: string): ShareModel {
  const state=parseGameState(value)
  if(state.status!=='completed')throw new Error('Önce turu tamamla.')
  const site=new URL(address)
  if(site.username||site.password||!(site.protocol==='https:'||site.protocol==='http:'&&['localhost','127.0.0.1'].includes(site.hostname)))throw new Error('Paylaşım adresi geçersiz.')
  const url=site.origin+'/'
  const dateLabel=new Intl.DateTimeFormat('tr-TR',{dateStyle:'long',timeZone:'Europe/Istanbul'}).format(new Date(state.play_date+'T12:00:00Z'))
  const label=(state.is_demo?'SENTETİK DENEME · ':'')+(state.mode==='practice'?'ARŞİV ANTRENMANI':'GÜNLÜK MAÇ')
  const streakText=state.mode==='official'&&!state.is_demo&&state.streak&&state.streak.current_streak>1?`${state.streak.current_streak} günlük seri`:null
  const shots=state.questions.map(q=>{
    const target=q.status==='goal'&&q.tier&&q.side?goalTarget(q.tier,q.side):null
    return {position:q.position,points:q.points,x:target?.x??null,y:target?.y??null,
      region:target?`${target.side==='left'?'Sol':'Sağ'} · ${target.label}`:'Süre doldu'}
  })
  const streakLine=streakText?`\n🔥 ${streakText}`:''
  const note=state.mode==='practice'||state.is_demo?'\nResmî sıralamaya dahil değildir.':''
  const text=`Doksana · ${dateLabel}\n${label}\n${state.total_points}/500 puan${streakLine}\n${shots.map(q=>q.points?`⚽ ${q.points}`:'○ 0').join(' · ')}${note}\n${url}`
  return {total:state.total_points,dateLabel,label,streakText,text,url,shots,filename:`doksana${state.mode==='practice'?'-antrenman':''}-${state.play_date}.png`}
}
