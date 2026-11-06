import { readFileSync } from 'node:fs'
import { spawnSync } from 'node:child_process'
import { randomBytes, createCipheriv, createDecipheriv } from 'node:crypto'
import { it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
it('şifrelenmiş yedeği ayrı boş DB’ye yükler; puan ve yetkiler korunur, silinmiş hesap tekrar açılmaz', async()=>{
  const source=await createDatabase();let target:Awaited<ReturnType<typeof createDatabase>>|undefined
  try {
    for(const name of ['prototype','daily-content','daily-schedule','leaderboard'])source.sql(readFileSync(`tests/fixtures/${name}.sql`,'utf8'))
    const day=source.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;")
    const owner=source.sql(`select doksana_test.scored_player('Yedek_500',500,'${day}');`)
    const dump=spawnSync('docker',['exec',source.name,'pg_dump','-U','postgres','--no-owner','--format=plain'],{maxBuffer:16*1024*1024})
    expect(dump.status).toBe(0)
    const key=randomBytes(32),iv=randomBytes(12),cipher=createCipheriv('aes-256-gcm',key,iv)
    const encrypted=Buffer.concat([cipher.update(dump.stdout),cipher.final()]),tag=cipher.getAuthTag()
    expect(encrypted.includes(Buffer.from('Yedek_500'))).toBe(false)
    const decipher=createDecipheriv('aes-256-gcm',key,iv);decipher.setAuthTag(tag)
    const restored=Buffer.concat([decipher.update(encrypted),decipher.final()])
    target=await createDatabase('none',true,undefined,'000000000000')
    target.sql(restored.toString())
    expect(target.sql('select total_points from doksana_game.official_results;')).toBe('500')
    expect(()=>target!.sql('set role anon;select * from doksana_game.rounds;')).toThrow(/permission denied/)
    expect(()=>target!.sql("set role authenticated;select public.doksana_maintenance('retention');")).toThrow(/permission denied/)
    // Geri açmadan önce Auth'ta artık bulunmadığı doğrulanmış sentetik hesabın silmesini yeniden uygula.
    const job=JSON.parse(target.sql(`select public.doksana_request_deletion('${owner}');`)).job
    const lease='af000000-0000-4000-8000-000000000001'
    target.sql(`select public.doksana_claim_deletions('${lease}');select public.doksana_finish_deletion('${job}','${lease}');`)
    expect(target.sql('select count(*) from doksana_game.official_results;')).toBe('0')
    expect(target.sql('select count(*) from doksana_auth.accounts;')).toBe('0')
  } finally { target?.close();source.close() }
})
