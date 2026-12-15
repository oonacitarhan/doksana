import { afterEach, describe, expect, it, vi } from 'vitest'
import { ApiError } from './api'
import { loadConnection } from './gameConnection'

const state = {
  id: '00000000-0000-4000-8000-000000000001',
  mode: 'official' as const,
  is_demo: false,
  publication_id: '93000000-0000-4000-8000-000000000001',
  publication_revision: 1,
  scoring_version: 'v1',
  play_date: '2026-11-06',
  status: 'in_progress' as const,
  opens_at: '2026-11-05T21:00:00Z',
  closes_at: '2026-11-06T21:00:00Z',
  server_now: '2026-11-06T12:00:00Z',
  total_points: 0,
  completed_at: null,
  revision: 0,
  questions: Array.from({ length: 5 }, (_, index) => ({
    position: index + 1,
    status: 'ready' as const,
    prompt: null,
    scope_note: null,
    started_at: null,
    deadline: null,
    points: 0,
    revision: 0,
    answer: null,
    tier: null,
    side: null,
  })),
}

afterEach(() => vi.unstubAllGlobals())

describe('loadConnection', () => {
  it('anasayfa açılışında /api/gun/bugun çağırmadan tek POST /api/turlar isteğiyle turu açar', async () => {
    const fetcher = vi.fn().mockResolvedValue(Response.json(state))
    vi.stubGlobal('fetch', fetcher)

    const connection = await loadConnection(undefined)

    expect(fetcher).toHaveBeenCalledTimes(1)
    expect(fetcher.mock.calls[0][0]).toBe('/api/turlar')
    expect(fetcher.mock.calls[0][1]).toMatchObject({ method: 'POST', body: '{}' })
    expect(connection).toMatchObject({ available: true, state })
  })

  it('bugünün oyunu hazır değilse tek istekle { available: false } döndürür', async () => {
    const fetcher = vi.fn().mockResolvedValue(Response.json({ available: false }))
    vi.stubGlobal('fetch', fetcher)

    const connection = await loadConnection(undefined)

    expect(fetcher).toHaveBeenCalledTimes(1)
    expect(fetcher.mock.calls[0][0]).toBe('/api/turlar')
    expect(connection).toEqual({ available: false })
  })

  it('arşiv turunda GET /api/turlar/:id çağırır ve resmî turu reddeder', async () => {
    const practice = { ...state, mode: 'practice' as const, closes_at: null }
    const fetcher = vi.fn().mockResolvedValueOnce(Response.json(practice))
    vi.stubGlobal('fetch', fetcher)

    const connection = await loadConnection(practice.id)

    expect(fetcher).toHaveBeenCalledTimes(1)
    expect(fetcher.mock.calls[0][0]).toBe(`/api/turlar/${practice.id}`)
    expect(connection).toMatchObject({ available: true, state: practice })

    fetcher.mockResolvedValueOnce(Response.json(state))
    await expect(loadConnection(state.id)).rejects.toThrow('Arşiv turu bulunamadı.')
  })

  it('503 ve 401 hatalarını ApiError olarak korur', async () => {
    vi.stubGlobal('fetch', vi.fn()
      .mockResolvedValueOnce(Response.json({ error: 'Oyun hizmetine ulaşılamadı. Yeniden deneyin.' }, { status: 503 }))
      .mockResolvedValueOnce(Response.json({ error: 'Hesap oturumu sona erdi. Google ile yeniden giriş yapın.' }, { status: 401 })))

    await expect(loadConnection(undefined)).rejects.toMatchObject({ status: 503 })
    await expect(loadConnection(undefined)).rejects.toBeInstanceOf(ApiError)
  })
})
