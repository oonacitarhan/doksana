import { it, expect } from 'vitest'
import { shareModel } from './share'
import type { GameState } from '../shared/game'
const result: GameState={id:'00000000-0000-4000-8000-000000000001',mode:'official',is_demo:false,
  publication_id:'00000000-0000-4000-8000-000000000002',publication_revision:1,scoring_version:'test-v1',play_date:'2026-11-05',
  opens_at:'2026-11-04T21:00:00Z',closes_at:'2026-11-05T21:00:00Z',server_now:'2026-11-05T20:00:00Z',
  total_points:500,status:'completed',completed_at:'2026-11-05T20:00:00Z',revision:5,
  questions:Array.from({length:5},(_,n)=>({position:n+1,status:'goal',prompt:'GİZLİ SORU',scope_note:'GİZLİ KAPSAM',
    started_at:'2026-11-05T19:00:00Z',deadline:'2026-11-05T19:00:30Z',points:100,revision:1,answer:'GİZLİ CEVAP',tier:5,side:n%2?'right':'left'}))}
it('paylaşım modeline cevap, soru, hesap veya tur kimliğini taşımaz; günü oynanan tarihten alır',()=>{
  const model=shareModel(result,'https://doksana.example/private?email=SECRET#token')
  expect(model.dateLabel).toBe('5 Kasım 2026')
  expect(model.url).toBe('https://doksana.example/')
  expect(model.filename).toBe('doksana-2026-11-05.png')
  expect(model.total).toBe(500);expect(model.shots).toHaveLength(5)
  expect(JSON.stringify(model)).not.toMatch(/GİZLİ|SECRET|00000000|question|answer|publication_id/)
})
it('antrenman ve sentetik sonucu açık etiketler; tamamlanmamış turu paylaşmaz',()=>{
  const practice=shareModel({...result,mode:'practice',closes_at:null,is_demo:true},'http://127.0.0.1:5173')
  expect(practice.label).toContain('SENTETİK');expect(practice.label).toContain('ANTRENMAN')
  expect(practice.text).toContain('Resmî sıralamaya dahil değildir.')
  expect(practice.streakText).toBeNull()
  expect(()=>shareModel({...result,status:'in_progress'},'https://doksana.example')).toThrow()
  expect(()=>shareModel(result,'javascript:alert(1)')).toThrow()
})
it('resmî ve demo dışı turlarda 2 gün ve üzeri seriyi paylaşım metnine ekler; 1 gün veya denemede eklemez',()=>{
  const withStreak=shareModel({...result,streak:{current_streak:4,best_streak:7,last_play_date:'2026-11-05'}},'https://doksana.example')
  expect(withStreak.streakText).toBe('4 günlük seri')
  expect(withStreak.text).toContain('4 günlük seri')
  expect(JSON.stringify(withStreak)).not.toMatch(/GİZLİ|question|answer/)

  const oneDay=shareModel({...result,streak:{current_streak:1,best_streak:4,last_play_date:'2026-11-05'}},'https://doksana.example')
  expect(oneDay.streakText).toBeNull()
  expect(oneDay.text).not.toContain('günlük seri')

  const demo=shareModel({...result,is_demo:true,streak:{current_streak:4,best_streak:7,last_play_date:'2026-11-05'}},'https://doksana.example')
  expect(demo.streakText).toBeNull()
  expect(demo.text).not.toContain('günlük seri')
})
