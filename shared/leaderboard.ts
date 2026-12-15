import {isRecord} from './game'
import {validDay} from './day'
export interface Profile {nickname:string|null}
export interface RankRow {rank:number;nickname:string;total_points:number}
interface BoardDate {play_date:string;server_now:string}
export type Leaderboard=BoardDate&({available:false;reason:'demo'|'unpublished'}|{available:true;ready:false}|{available:true;ready:true;total_players:number;entries:RankRow[]})
export type MyRank={play_date:string}&({eligible:false;reason:'demo'|'unpublished'|'nickname'|'not_finished'|'updating'}|({eligible:true;percentile?:number;population_size?:number}&RankRow))
const integer=(v:unknown,min=0):v is number=>typeof v==='number'&&Number.isSafeInteger(v)&&v>=min
const nickname=(v:unknown):v is string=>typeof v==='string'&&v.length>=3&&v.length<=24
function rankRow(v:unknown):RankRow{
  if(!isRecord(v)||!integer(v.rank,1)||!nickname(v.nickname)||!integer(v.total_points)||v.total_points>500||v.total_points%20!==0)throw new Error('Geçersiz sıralama satırı.')
  return{rank:v.rank,nickname:v.nickname,total_points:v.total_points}
}
export function parseProfile(v:unknown):Profile{
  if(!isRecord(v)||!(v.nickname===null||nickname(v.nickname)))throw new Error('Geçersiz profil yanıtı.')
  return{nickname:v.nickname}
}
export function parseLeaderboard(v:unknown):Leaderboard{
  if(!isRecord(v)||typeof v.play_date!=='string'||!validDay(v.play_date)||typeof v.server_now!=='string'||!Number.isFinite(Date.parse(v.server_now)))throw new Error('Geçersiz sıralama tarihi.')
  const date={play_date:v.play_date,server_now:v.server_now}
  if(v.available===false&&['demo','unpublished'].includes(String(v.reason)))return{...date,available:false,reason:v.reason as 'demo'|'unpublished'}
  if(v.available===true&&v.ready===false)return{...date,available:true,ready:false}
  if(v.available!==true||v.ready!==true||!integer(v.total_players)||!Array.isArray(v.entries)||v.entries.length!==Math.min(50,v.total_players))throw new Error('Geçersiz sıralama listesi.')
  const entries=v.entries.map(rankRow)
  if(new Set(entries.map(row=>row.nickname)).size!==entries.length||entries.some((row,n)=>row.rank!==(n>0&&row.total_points===entries[n-1].total_points?entries[n-1].rank:n+1)||n>0&&row.total_points>entries[n-1].total_points))throw new Error('Tutarsız sıralama.')
  return{...date,available:true,ready:true,total_players:v.total_players,entries}
}
export function parseMyRank(v:unknown):MyRank{
  if(!isRecord(v)||typeof v.play_date!=='string'||!validDay(v.play_date))throw new Error('Geçersiz kişisel sıra.')
  if(v.eligible===true){
    const base:Extract<MyRank,{eligible:true}>={eligible:true,play_date:v.play_date,...rankRow(v)}
    const hasPercentile=v.percentile!==undefined&&v.percentile!==null
    const hasPopulation=v.population_size!==undefined&&v.population_size!==null
    if(hasPercentile||hasPopulation){
      if(!integer(v.percentile,0)||v.percentile>100||!integer(v.population_size,20))throw new Error('Geçersiz kişisel yüzdelik.')
      base.percentile=v.percentile
      base.population_size=v.population_size
    }
    return base
  }
  if(v.eligible===false&&['demo','unpublished','nickname','not_finished','updating'].includes(String(v.reason)))return{eligible:false,play_date:v.play_date,reason:v.reason as Extract<MyRank,{eligible:false}>['reason']}
  throw new Error('Geçersiz kişisel sıra.')
}
