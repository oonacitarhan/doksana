import{deletionAvailable,runDeletions}from'./deletion'
import{databaseRpc,type GameBindings}from'./http'
import{isRecord}from'../shared/game'
const tasks=['schedule','close_official','retention','rates','guests']as const
type Task=typeof tasks[number]
type TaskReport={task:Task;ok:false}|{task:Task;ok:true;processed:number;remaining:boolean;busy:boolean;counts:Record<string,number>}
export async function runMaintenance(env:GameBindings){
  const reports:TaskReport[]=[]
  for(const task of tasks){
    try{
      const value=await databaseRpc(env,task==='schedule'?'doksana_auto_schedule':task==='rates'?'doksana_rate_maintenance':task==='guests'?'doksana_guest_maintenance':'doksana_maintenance',task==='schedule'?{}:{p_task:task})
      if(!isRecord(value)||value.task!==task||typeof value.processed!=='number'||!Number.isSafeInteger(value.processed)||value.processed<0
        ||typeof value.remaining!=='boolean'||typeof value.busy!=='boolean'||!isRecord(value.counts))throw new Error('Geçersiz bakım yanıtı.')
      const counts:Record<string,number>={}
      for(const key of ['publications','submissions','audit','auth','runs','rate_buckets','guests']){const n=value.counts[key];if(typeof n==='number'&&Number.isSafeInteger(n)&&n>=0)counts[key]=n}
      reports.push({task,ok:true,processed:value.processed,remaining:value.remaining,busy:value.busy,counts})
    }catch{reports.push({task,ok:false})}
  }
  return{ok:reports.every(task=>task.ok),tasks:reports}
}
export async function scheduled(_event:{cron:string;scheduledTime:number},env:GameBindings){
  const report=await runMaintenance(env)
  const deletions=deletionAvailable(env)?await runDeletions(env):{ok:true,disabled:true,processed:0}
  if(!deletions.ok){console.error(JSON.stringify({event:'account_deletion_failed'}));throw new Error('Hesap silme tamamlanamadı.')}
  if(!report.ok){console.error(JSON.stringify({event:'maintenance_failed',tasks:report.tasks.filter(task=>!task.ok).map(task=>task.task)}));throw new Error('Düzenli bakım tamamlanamadı.')}
  console.log(JSON.stringify({event:'maintenance_completed',tasks:report.tasks,deletions}))
}
