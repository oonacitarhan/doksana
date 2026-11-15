import { isRecord } from './game'
import { validDay } from './day'
export function parseOperations(value: unknown) {
  if(!isRecord(value)||typeof value.checked_at!=='string'||!Number.isFinite(Date.parse(value.checked_at)))throw new Error('İşletim raporu geçersiz.')
  const number=(n:unknown)=>{if(typeof n!=='number'||!Number.isSafeInteger(n)||n<0)throw new Error('İşletim sayacı geçersiz.');return n}
  if(!Array.isArray(value.missing_days)||value.missing_days.length>14||!value.missing_days.every(v=>typeof v==='string'&&validDay(v))
    ||!Array.isArray(value.tasks)||![4,5].includes(value.tasks.length))throw new Error('İşletim takvimi geçersiz.')
  const tasks=value.tasks.map(v=>{
    if(!isRecord(v)||!['schedule','close_official','retention','rates','guests'].includes(String(v.task))
      ||!(v.completed_at===null||typeof v.completed_at==='string'&&Number.isFinite(Date.parse(v.completed_at)))
      ||typeof v.remaining!=='boolean')throw new Error('Bakım raporu geçersiz.')
    return{task:String(v.task),completed_at:v.completed_at as string|null,remaining:v.remaining}
  })
  if(new Set(tasks.map(t=>t.task)).size!==tasks.length)throw new Error('Bakım görevi yinelenmiş.')
  if(!['close_official','retention','rates','guests'].every(name=>tasks.some(t=>t.task===name)))throw new Error('Bakım görevi eksik.')
  return{checked_at:value.checked_at,database_bytes:number(value.database_bytes),expired_submissions:number(value.expired_submissions),overdue_guests:number(value.overdue_guests),
    pending_deletions:number(value.pending_deletions),closed_rounds:number(value.closed_rounds),missing_days:value.missing_days as string[],tasks}
}
export type Operations=ReturnType<typeof parseOperations>
