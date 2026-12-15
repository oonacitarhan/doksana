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

it('paylaşım metni kademe renkli kareler, performans kademesi ve isteğe bağlı yüzdelik içerir',()=>{
  const mixed: GameState = {
    ...result,
    total_points: 200,
    questions: [
      { ...result.questions[0], position: 1, tier: 1, points: 20 },
      { ...result.questions[1], position: 2, tier: 2, points: 40 },
      { ...result.questions[2], position: 3, tier: 3, points: 60 },
      { ...result.questions[3], position: 4, tier: 4, points: 80 },
      { ...result.questions[4], position: 5, status: 'expired', answer: null, tier: null, side: null, points: 0 },
    ],
  }
  const daily = shareModel(mixed, 'https://doksana.example/', {
    available: true, mode: 'official', play_date: '2026-11-05', percentile: 68, total_players: 45,
  })
  expect(daily.band.label).toBe('1. Lig')
  expect(daily.text).toContain('200/500 puan · 1. Lig')
  expect(daily.text).toContain('Bugünkü oyuncuların %68’inden yüksek')
  expect(daily.text).toContain('🟩 20 · 🟦 40 · 🟪 60 · 🟥 80 · ⬛ 0')
  expect(daily.text).not.toContain('⚽')
  expect(daily.text).not.toContain('GİZLİ')

  const top = shareModel(result, 'https://doksana.example/')
  expect(top.band.label).toBe('Doksana Efsanesi')
  expect(top.text).toContain('🟨 100 · 🟨 100 · 🟨 100 · 🟨 100 · 🟨 100')

  const archive = shareModel({ ...mixed, mode: 'practice', closes_at: null }, 'https://doksana.example/', {
    available: true, mode: 'practice', play_date: '2026-11-05', percentile: 72, total_players: 30,
  })
  expect(archive.text).toContain('Arşiv karşılaştırması: o günün oyuncularının %72’inden yüksek')

  const demo = shareModel({ ...mixed, is_demo: true }, 'https://doksana.example/', {
    available: true, mode: 'official', play_date: '2026-11-05', percentile: 90, total_players: 50,
  })
  expect(demo.percentileLine).toBeNull()
  expect(demo.text).not.toContain('%90')
})
