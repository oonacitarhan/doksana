import { request } from './api'
import { parseGameState, parseOpenRound } from '../shared/game'
import type { GameState } from '../shared/game'

export type Connection = { available: false } | { available: true; state: GameState; elapsed: number }

export async function loadConnection(archiveRound: string | undefined): Promise<Connection> {
  if (archiveRound) {
    const response = await request(`/api/turlar/${archiveRound}`)
    const state = parseGameState(response.value)
    if (state.mode !== 'practice') throw new Error('Arşiv turu bulunamadı.')
    return { available: true, state, elapsed: response.elapsed }
  }
  const response = await request('/api/turlar', {})
  const opened = parseOpenRound(response.value)
  if ('available' in opened) return { available: false }
  return { available: true, state: opened, elapsed: response.elapsed }
}
