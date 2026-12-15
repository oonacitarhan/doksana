import { describe, expect, it } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import { RoundSummary } from './Game'
import type { GameState } from '../shared/game'
import { rarityLevels } from './rarity'

const completedDaily: GameState = {
  id: '00000000-0000-4000-8000-000000000001',
  mode: 'official',
  is_demo: false,
  publication_id: '00000000-0000-4000-8000-000000000002',
  publication_revision: 1,
  scoring_version: 'v1',
  play_date: '2026-11-06',
  opens_at: '2026-11-05T21:00:00Z',
  closes_at: '2026-11-06T21:00:00Z',
  server_now: '2026-11-06T12:00:00Z',
  status: 'completed',
  completed_at: '2026-11-06T11:55:00Z',
  total_points: 320,
  revision: 5,
  questions: [
    { position: 1, status: 'goal', prompt: 'S1', scope_note: null, started_at: '2026-11-06T11:50:00Z', deadline: '2026-11-06T11:50:30Z', points: 20, revision: 1, answer: 'Cevap 1', tier: 1, side: 'left' },
    { position: 2, status: 'goal', prompt: 'S2', scope_note: null, started_at: '2026-11-06T11:51:00Z', deadline: '2026-11-06T11:51:30Z', points: 60, revision: 1, answer: 'Cevap 2', tier: 3, side: 'right' },
    { position: 3, status: 'goal', prompt: 'S3', scope_note: null, started_at: '2026-11-06T11:52:00Z', deadline: '2026-11-06T11:52:30Z', points: 80, revision: 1, answer: 'Cevap 3', tier: 4, side: 'left' },
    { position: 4, status: 'goal', prompt: 'S4', scope_note: null, started_at: '2026-11-06T11:53:00Z', deadline: '2026-11-06T11:53:30Z', points: 100, revision: 1, answer: 'Cevap 4', tier: 5, side: 'right' },
    { position: 5, status: 'goal', prompt: 'S5', scope_note: null, started_at: '2026-11-06T11:54:00Z', deadline: '2026-11-06T11:54:30Z', points: 60, revision: 1, answer: 'Cevap 5', tier: 3, side: 'left' },
  ],
}

describe('Maç sonu raporu', () => {
  it('günlük resmî turda performans kademesini, 5 basamaklı merdiveni, yüzdeliği ve /siralama bağlantısını gösterir', () => {
    const markup = renderToStaticMarkup(
      <RoundSummary
        state={completedDaily}
        percentile={{ available: true, mode: 'official', play_date: '2026-11-06', percentile: 78, total_players: 42 }}
      />,
    )
    expect(markup).toContain('320')
    expect(markup).toContain('Süper Lig')
    expect(markup).toContain('Halı Saha')
    expect(markup).toContain('Amatör Lig')
    expect(markup).toContain('1. Lig')
    expect(markup).toContain('Doksana Efsanesi')
    expect(markup).toContain('aria-current="step"')
    expect(markup).toContain('%78')
    expect(markup).toContain('href="/siralama"')
    expect(markup).toContain(rarityLevels[0].color)
    expect(markup).toContain(rarityLevels[4].color)
  })

  it('20 oyuncunun altında sayısal yüzdelik gizlenir ve sakin bilgi notu gösterilir', () => {
    const markup = renderToStaticMarkup(
      <RoundSummary
        state={completedDaily}
        percentile={{ available: false, reason: 'insufficient_sample', mode: 'official', play_date: '2026-11-06', min_players: 20 }}
      />,
    )
    expect(markup).toContain('Süper Lig')
    expect(markup).toContain('daha fazla oyuncu turunu tamamladığında açılır')
    expect(markup).not.toContain('%')
  })

  it('arşiv antrenmanında tarihsel karşılaştırma etiketi ve /arsiv bağlantısı gösterir', () => {
    const archiveState: GameState = { ...completedDaily, mode: 'practice', closes_at: null }
    const markup = renderToStaticMarkup(
      <RoundSummary
        state={archiveState}
        archiveRound={archiveState.id}
        percentile={{ available: true, mode: 'practice', play_date: '2026-11-06', percentile: 64, total_players: 35 }}
      />,
    )
    expect(markup).toContain('Arşiv karşılaştırması')
    expect(markup).toContain('%64')
    expect(markup).toContain('href="/arsiv"')
    expect(markup).not.toContain('href="/siralama"')
  })

  it('sentetik deneme turunda hiçbir zaman yüzdelik göstermez', () => {
    const demoState: GameState = { ...completedDaily, is_demo: true }
    const markup = renderToStaticMarkup(
      <RoundSummary
        state={demoState}
        percentile={{ available: true, mode: 'official', play_date: '2026-11-06', percentile: 90, total_players: 50 }}
      />,
    )
    expect(markup).toContain('Süper Lig')
    expect(markup).not.toContain('%90')
  })
})
