import { parseGameState } from '../shared/game'
import type { GameState } from '../shared/game'
import { shotMapMarkers } from './penalty'
export interface ShareShot { position: number; points: number; x: number | null; y: number | null; region: string }
export interface ShareModel { total: number; dateLabel: string; label: string; text: string; url: string; filename: string; shots: ShareShot[] }
export function shareModel(value: GameState, address: string): ShareModel {
  const state=parseGameState(value)
  if(state.status!=='completed')throw new Error('Önce turu tamamla.')
  const site=new URL(address)
  if(site.username||site.password||!(site.protocol==='https:'||site.protocol==='http:'&&['localhost','127.0.0.1'].includes(site.hostname)))throw new Error('Paylaşım adresi geçersiz.')
  const url=site.origin+'/'
  const dateLabel=new Intl.DateTimeFormat('tr-TR',{dateStyle:'long',timeZone:'Europe/Istanbul'}).format(new Date(state.play_date+'T12:00:00Z'))
  const label=(state.is_demo?'SENTETİK DENEME · ':'')+(state.mode==='practice'?'ARŞİV ANTRENMANI':'GÜNLÜK MAÇ')
  const markers=new Map(shotMapMarkers(state.questions).map(marker=>[marker.position,marker]))
  const shots=state.questions.map(q=>{
    const marker=markers.get(q.position)??null
    return {position:q.position,points:q.points,x:marker?.x??null,y:marker?.y??null,
      region:marker?`${marker.target.side==='left'?'Sol':'Sağ'} · ${marker.target.label}`:'Süre doldu'}
  })
  const note=state.mode==='practice'||state.is_demo?'\nResmî sıralamaya dahil değildir.':''
  const text=`Doksana · ${dateLabel}\n${label}\n${state.total_points}/500 puan\n${shots.map(q=>q.points?`⚽ ${q.points}`:'○ 0').join(' · ')}${note}\n${url}`
  return {total:state.total_points,dateLabel,label,text,url,shots,filename:`doksana${state.mode==='practice'?'-antrenman':''}-${state.play_date}.png`}
}
