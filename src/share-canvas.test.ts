import { describe, expect, it, vi } from 'vitest'
import type { GameState } from '../shared/game'
import { shareModel } from './share'
import { resultPng } from './share-canvas'

const sameCornerResult: GameState = {
  id: '00000000-0000-4000-8000-000000000001',
  mode: 'official',
  is_demo: false,
  publication_id: '00000000-0000-4000-8000-000000000002',
  publication_revision: 1,
  scoring_version: 'test-v1',
  play_date: '2026-11-05',
  opens_at: '2026-11-04T21:00:00Z',
  closes_at: '2026-11-05T21:00:00Z',
  server_now: '2026-11-05T20:00:00Z',
  total_points: 500,
  status: 'completed',
  completed_at: '2026-11-05T20:00:00Z',
  revision: 5,
  questions: Array.from({ length: 5 }, (_, n) => ({
    position: n + 1,
    status: 'goal',
    prompt: 'GİZLİ SORU',
    scope_note: 'GİZLİ KAPSAM',
    started_at: '2026-11-05T19:00:00Z',
    deadline: '2026-11-05T19:00:30Z',
    points: 100,
    revision: 1,
    answer: 'GİZLİ CEVAP',
    tier: 5,
    side: 'left',
  })),
}

describe('Paylaşım kartı canvas çizimi', () => {
  it('doksana sözcüğünü beyaz, noktasını kırmızı çizer ve aynı köşedeki beş golü çakıştırmaz', async () => {
    const fillTexts: { text: string; x: number; y: number; fillStyle: unknown }[] = []
    const arcs: { x: number; y: number; radius: number }[] = []
    let fillStyle: unknown = ''

    const ctx = {
      font: '',
      textAlign: 'left',
      strokeStyle: '',
      lineWidth: 1,
      get fillStyle() { return fillStyle },
      set fillStyle(value: unknown) { fillStyle = value },
      createLinearGradient: () => ({ addColorStop: vi.fn() }),
      fillRect: vi.fn(),
      strokeRect: vi.fn(),
      beginPath: vi.fn(),
      moveTo: vi.fn(),
      lineTo: vi.fn(),
      stroke: vi.fn(),
      fill: vi.fn(),
      measureText: vi.fn((value: string) => ({ width: value.length * 48 })),
      fillText: vi.fn((text: string, x: number, y: number) => {
        fillTexts.push({ text, x, y, fillStyle })
      }),
      arc: vi.fn((x: number, y: number, radius: number) => {
        arcs.push({ x, y, radius })
      }),
    }

    const blob = new Blob(['png'], { type: 'image/png' })
    const canvas = {
      width: 0,
      height: 0,
      getContext: vi.fn(() => ctx),
      toBlob: vi.fn((cb: (value: Blob | null) => void) => cb(blob)),
    } as unknown as HTMLCanvasElement

    const model = shareModel(sameCornerResult, 'https://doksana.example')
    expect(await resultPng(canvas, model)).toBe(blob)

    expect(ctx.measureText).toHaveBeenCalledWith('doksana')
    expect(fillTexts[0]).toEqual({ text: 'doksana', x: 80, y: 145, fillStyle: '#f3f4f6' })
    expect(fillTexts[1]).toEqual({ text: '.', x: 80 + 'doksana'.length * 48, y: 145, fillStyle: '#d72638' })

    const goalMarkers = arcs.filter(a => a.radius === 17)
    expect(goalMarkers).toHaveLength(5)
    for (const [index, marker] of goalMarkers.entries()) {
      for (const other of goalMarkers.slice(index + 1)) {
        expect(Math.hypot(marker.x - other.x, marker.y - other.y)).toBeGreaterThanOrEqual(34)
      }
    }
  })
})
