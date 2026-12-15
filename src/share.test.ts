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
  expect(()=>shareModel({...result,status:'in_progress'},'https://doksana.example')).toThrow()
  expect(()=>shareModel(result,'javascript:alert(1)')).toThrow()
})
it('aynı köşedeki beş gol için çakışmayan harita koordinatları üretir',()=>{
  const sameCorner: GameState={...result,questions:result.questions.map(q=>({...q,tier:5,side:'left'}))}
  const model=shareModel(sameCorner,'https://doksana.example')
  expect(model.shots).toHaveLength(5)
  for(const [index,shot] of model.shots.entries()){
    expect(shot.x).not.toBeNull();expect(shot.y).not.toBeNull()
    expect(shot.region).toBe('Sol · Doksana')
    for(const other of model.shots.slice(index+1)){
      expect(Math.hypot((shot.x as number)-(other.x as number),(shot.y as number)-(other.y as number))).toBeGreaterThanOrEqual(24)
    }
  }
})
