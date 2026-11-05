import { readFileSync } from 'node:fs'
import { it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'

it('beşli migration eski prototip golünü korur ve resmî günlük sonuçla birleştirmez', async () => {
  const db = await createDatabase('none', true, undefined, '202611060005_daily_publications.sql')
  try {
    db.sql(readFileSync('tests/fixtures/prototype.sql', 'utf8'))
    const hash = 'a'.repeat(64)
    const old = JSON.parse(db.sql(`select public.doksana_open_round('${hash}');`))
    db.sql(`select public.doksana_start_round('${hash}', '${old.id}');
      select public.doksana_answer('${hash}', '${old.id}', gen_random_uuid(), 'İlhan Mansız');`)
    db.sql(readFileSync('supabase/migrations/202611060006_daily_rounds.sql', 'utf8'))
    expect(db.sql(`select mode from doksana_game.rounds where id = '${old.id}';`)).toBe('prototype')
    expect(db.sql(`select status, points, position from doksana_game.round_questions where round_id = '${old.id}';`)).toBe('goal|80|1')
    expect(db.sql(`select normalized_key, position from doksana_game.submissions where round_id = '${old.id}';`)).toBe('ilhan mansiz|1')
    expect(() => db.sql(`select public.doksana_get_round('${hash}', '${old.id}');`)).toThrow(/Tur bulunamadı/)
    for (const file of ['daily-content', 'daily-schedule']) db.sql(readFileSync(`tests/fixtures/${file}.sql`, 'utf8'))
    const today = JSON.parse(db.sql(`select public.doksana_open_round('${hash}');`))
    expect(today.id).not.toBe(old.id)
    expect(today.total_points).toBe(0)
    expect(today.questions).toHaveLength(5)
  } finally { db.close() }
})
