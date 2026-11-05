import { readFileSync } from 'node:fs'
import { beforeAll, afterAll, beforeEach, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'

let db: Awaited<ReturnType<typeof createDatabase>>
const user = 'a0000000-0000-4000-8000-000000000001'
const hash = 'a'.repeat(64)
beforeAll(async () => {
  db = await createDatabase()
  for (const file of ['prototype', 'daily-content', 'daily-schedule']) db.sql(readFileSync(`tests/fixtures/${file}.sql`, 'utf8'))
})
afterAll(() => db?.close())
beforeEach(() => db.sql('truncate doksana_game.guests cascade;'))
const open = (owner = hash) => JSON.parse(db.sql(`select public.doksana_open_round('${owner}');`))
const link = (guestHash: string | null = null, round: string | null = null) => JSON.parse(db.sql(
  `select public.doksana_link_account('${user}', ${guestHash ? `'${guestHash}'` : 'null'}, ${round ? `'${round}'` : 'null'});`))

it('misafir turunu aynı soru, süre ve gönderimlerle hesaba taşır; eski çerez erişemez', () => {
  const round = open()
  const active = JSON.parse(db.sql(`select public.doksana_start_round('${hash}', '${round.id}', 1);`))
  db.sql(`select public.doksana_answer('${hash}', '${round.id}', 1, gen_random_uuid(), 'Yanlış');`)
  const account = link(hash, round.id)
  expect(account.claim).toBe('claimed')
  expect(link(hash, round.id).claim).toBe('already_owned')
  const resumed = open(account.owner_hash)
  expect(resumed.id).toBe(round.id)
  expect(resumed.questions[0].deadline).toBe(active.questions[0].deadline)
  expect(db.sql('select count(*) from doksana_game.submissions;')).toBe('1')
  expect(() => db.sql(`select public.doksana_get_round('${hash}', '${round.id}');`)).toThrow(/Tur bulunamadı/)
})

it('hesabın aynı gündeki düşük puanlı turunu yüksek misafir sonucuyla değiştirmez', () => {
  const account = link()
  const saved = open(account.owner_hash)
  db.sql(`select public.doksana_start_round('${account.owner_hash}', '${saved.id}', 1);
    select public.doksana_answer('${account.owner_hash}', '${saved.id}', 1, gen_random_uuid(), 'Rüştü Reçber');`)
  const guest = open()
  db.sql(`select public.doksana_start_round('${hash}', '${guest.id}', 1);
    select public.doksana_answer('${hash}', '${guest.id}', 1, gen_random_uuid(), 'Arda Güler');`)
  expect(link(hash, guest.id).claim).toBe('account_kept')
  expect(open(account.owner_hash).id).toBe(saved.id)
  expect(open(account.owner_hash).total_points).toBe(20)
  expect(open().total_points).toBe(100)
})

it('iki cihazın eşzamanlı misafir bağlamasında aynı hesaba tek tur bırakır', async () => {
  const one = open(); const otherHash = 'b'.repeat(64); const two = open(otherHash)
  const responses = await Promise.all([[hash, one.id], [otherHash, two.id]].map(([owner, id], n) =>
    db.sqlAsync(`select public.doksana_link_account('${user}', '${owner}', '${id}');`, `claim_${n}`)))
  const claims = responses.map((value) => JSON.parse(value))
  expect(claims.map((value) => value.claim).sort()).toEqual(['account_kept', 'claimed'])
  expect(claims[0].owner_hash).toBe(claims[1].owner_hash)
  expect([one.id, two.id]).toContain(open(claims[0].owner_hash).id)
  expect(db.sql('select count(*) from doksana_auth.accounts;')).toBe('1')
})

it('başkasının turunu ve başka hesabın oyuncu kaydını sahiplenemez', () => {
  const guest = open()
  expect(() => link('b'.repeat(64), guest.id)).toThrow(/Tur bulunamadı/)
  const account = link()
  const owned = open(account.owner_hash)
  expect(() => db.sql(`select public.doksana_link_account('a0000000-0000-4000-8000-000000000002',
    '${account.owner_hash}', '${owned.id}');`)).toThrow(/Tur bulunamadı/)
})

it('giriş öncesi seçilen tur gece yarısından sonra bağlansa da süresi sıfırlanmaz', () => {
  const guest = open()
  db.sql(`select public.doksana_start_round('${hash}', '${guest.id}', 1);
    update doksana_game.rounds set closes_at = clock_timestamp() - interval '1 second' where id = '${guest.id}';`)
  const account = link(hash, guest.id)
  const resumed = JSON.parse(db.sql(`select public.doksana_get_round('${account.owner_hash}', '${guest.id}');`))
  expect(resumed.status).toBe('completed')
  expect(resumed.total_points).toBe(0)
})

it('anonim ve authenticated rollerine hesap eşleme RPC ve tablolarını kapatır', () => {
  for (const role of ['anon', 'authenticated']) {
    expect(() => db.sql(`set role ${role}; select public.doksana_link_account('${user}', null, null);`)).toThrow(/permission denied/)
  }
  expect(() => db.sql('set role service_role; select * from doksana_auth.accounts;')).toThrow(/permission denied/)
})
