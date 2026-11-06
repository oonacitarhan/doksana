import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
let db: Awaited<ReturnType<typeof createDatabase>>, day: string
beforeAll(async () => { db = await createDatabase(); for (const name of ['prototype','daily-content','daily-schedule','leaderboard']) db.sql(readFileSync(`tests/fixtures/${name}.sql`, 'utf8')); day = db.sql("select ((clock_timestamp() at time zone 'Europe/Istanbul')::date-2)::text;") })
afterAll(() => db?.close())
it('yalnız 30 gün hareketsiz misafiri siler; hesap, antrenman ayrıntısı ve yeni etkinlik korunur', () => {
  const stale = db.sql(`select doksana_test.scored_player(null,100,'${day}',false);`)
  const active = db.sql(`select doksana_test.scored_player(null,200,'${day}',false);`)
  const account = db.sql(`select doksana_test.scored_player('Korunan_Hesap',500,'${day}');`)
  db.sql(`select doksana_test.scored_player(null,0,'${day}',true,'practice',false);
    update doksana_game.guests set last_seen_at=clock_timestamp()-interval '31 days';`)
  expect(JSON.parse(db.sql(`select public.doksana_actor_check('${active}','play',null);`)).allowed).toBe(true)
  expect(JSON.parse(db.sql("select public.doksana_guest_maintenance('guests');"))).toMatchObject({processed:1,remaining:false})
  expect(db.sql(`select count(*) from doksana_game.guests where session_hash='${stale}';`)).toBe('0')
  expect(db.sql(`select count(*) from doksana_game.guests where session_hash='${active}';`)).toBe('1')
  expect(db.sql(`select total_points from doksana_game.official_results o join doksana_game.rounds r on r.id=o.round_id join doksana_game.guests g on g.id=r.guest_id where g.session_hash='${account}';`)).toBe('500')
  expect(db.sql("select count(*) from doksana_game.rounds where mode='practice';")).toBe('1')
  for (const role of ['anon','authenticated']) expect(() => db.sql(`set role ${role};select public.doksana_guest_maintenance('guests');`)).toThrow(/permission denied/)
})
