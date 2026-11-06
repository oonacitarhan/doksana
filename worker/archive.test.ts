import { it, expect } from 'vitest'
import { parseArchive } from '../shared/archive'
import { validDay } from '../shared/day'
it('arşiv yanıtından yalnız izinli alanları seçer; sıralama/imleç ve puan bozukluğunu reddeder', () => {
  const day={play_date:'2026-11-05',is_demo:true,active_round_id:null,official_result:null,last_practice:{total_points:100,completed_at:'2026-11-06T00:00:00Z',secret:'saklı'},best_practice:null,answer_key:['saklı']}
  const page={days:[day],next_before:null,server_now:'2026-11-06T00:00:00Z'}
  expect(JSON.stringify(parseArchive(page))).not.toContain('saklı')
  expect(()=>parseArchive({...page,days:[day,day]})).toThrow()
  expect(()=>parseArchive({...page,next_before:'2026-11-05'})).toThrow()
  expect(()=>parseArchive({...page,days:[{...day,last_practice:{...day.last_practice,total_points:550}}]})).toThrow()
})
it('ISO tarihini takvimle doğrular; URL ve taşmış gün kabul etmez', () => {
  expect(validDay('2026-02-28')).toBe(true)
  for(const value of ['2026-02-30','2026-13-01','//evil.example','2026-1-01','0000-00-00']) expect(validDay(value)).toBe(false)
})
