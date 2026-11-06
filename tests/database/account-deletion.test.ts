import { beforeAll, afterAll, it, expect } from 'vitest'
import { createDatabase } from '../../scripts/database'
let db: Awaited<ReturnType<typeof createDatabase>>
const user='ac000000-0000-4000-8000-000000000001', lease='ac000000-0000-4000-8000-000000000002'
beforeAll(async()=>{db=await createDatabase()});afterAll(()=>db?.close())
it('silme isteği oturumları iptal eder, yeni girişi engeller; tamamlanınca hesap ve iş kimliği silinir',()=>{
  const owner=JSON.parse(db.sql(`select public.doksana_link_account('${user}',null,null);`)).owner_hash
  const job=JSON.parse(db.sql(`select public.doksana_request_deletion('${owner}');`)).job
  expect(JSON.parse(db.sql(`select public.doksana_request_deletion('${owner}');`)).job).toBe(job)
  expect(()=>db.sql(`select public.doksana_link_account('${user}',null,null);`)).toThrow(/siliniyor/)
  const claimed=JSON.parse(db.sql(`select public.doksana_claim_deletions('${lease}');`))
  expect(claimed).toHaveLength(1);expect(claimed[0]).toMatchObject({job,user_id:user})
  expect(JSON.parse(db.sql("select public.doksana_claim_deletions(gen_random_uuid());"))).toEqual([])
  expect(()=>db.sql(`select public.doksana_finish_deletion('${job}',gen_random_uuid());`)).toThrow()
  db.sql(`select public.doksana_finish_deletion('${job}','${lease}');select public.doksana_finish_deletion('${job}','${lease}');`)
  expect(db.sql('select count(*) from doksana_auth.accounts;')).toBe('0')
  expect(db.sql('select count(*) from doksana_game.guests;')).toBe('0')
  expect(db.sql('select count(*) from doksana_auth.deletions;')).toBe('0')
  for(const role of ['anon','authenticated'])expect(()=>db.sql(`set role ${role};select public.doksana_request_deletion('${owner}');`)).toThrow(/permission denied/)
})
it('başarısız eski işler yeni silme isteklerinin önünü sonsuza dek kapatmaz',()=>{
  db.sql(`do $$declare owner text;begin for n in 1..6 loop owner:=public.doksana_link_account(gen_random_uuid(),null,null)->>'owner_hash';perform public.doksana_request_deletion(owner);end loop;end;$$;
    select public.doksana_claim_deletions('${lease}');`)
  const fresh=db.sql('select job from doksana_auth.deletions where lease is null;')
  db.sql("update doksana_auth.deletions set lease_until=clock_timestamp()-interval '1 second' where lease is not null;")
  const next=JSON.parse(db.sql('select public.doksana_claim_deletions(gen_random_uuid());'))
  expect(next.some((v:{job:string})=>v.job===fresh)).toBe(true)
})
