import { it, expect } from 'vitest'
import { createLocalGame } from '../../scripts/local-game'
import app from '../../worker/index'
it('Worker scheduled girişi bütün güvenli bakım görevlerini DB’ye bağlar',async()=>{
  const game=await createLocalGame()
  try {
    await app.scheduled({cron:'*/10 * * * *',scheduledTime:Date.now()},{DATABASE_RPC_URL:game.rpcUrl,DATABASE_SERVICE_KEY:game.serviceKey,LOCAL_PROTOTYPE:'true'})
    expect(game.db.sql("select string_agg(task,',' order by task)from doksana_ops.runs;")).toBe('close_official,guests,rates,retention,schedule')
  } finally {game.close()}
})
