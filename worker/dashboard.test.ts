import { expect, it } from 'vitest'
import { parseDashboard, scoreBands } from '../shared/dashboard'

const empty = () => ({
  checked_at: '2026-11-07T12:00:00Z', today: '2026-11-07', play_date: '2026-11-07',
  totals: { registered_users: 3, guest_players: 0, games_started: 0, official_started: 0, practice_started: 0 },
  daily: { registered_players: 0, guest_players: 0, new_registrations: 1, opened: 0, started: 0, completed: 0, in_progress: 0, practice_started: 0 },
  scores: { total: 0, average: null, minimum: null, maximum: null },
  distribution: scoreBands.map(label => ({ label, count: 0 })), questions: [],
})
it('yalnız rapor alanlarını seçer; ham oyuncu veya oturum alanlarını geçirmez', () => {
  const value = empty()
  expect(parseDashboard({ ...value, user_id: 'private', totals: { ...value.totals, session_hash: 'private' } })).toEqual(value)
})
it('boş veri ile sıfır puanı ayırır; tutarsız oyun, dağılım ve ortalamayı reddeder', () => {
  const value = empty()
  expect(parseDashboard(value).scores.average).toBeNull()
  const played = { ...value, totals: { ...value.totals, games_started: 1, official_started: 1 },
    daily: { ...value.daily, opened: 1, started: 1, completed: 1 },
    scores: { total: 0, average: 0, minimum: 0, maximum: 0 },
    distribution: value.distribution.map((b, index) => ({ ...b, count: index === 0 ? 1 : 0 })),
  }
  expect(parseDashboard(played).scores.average).toBe(0)
  for (const bad of [
    { ...value, daily: { ...value.daily, completed: 1 } },
    { ...value, totals: { ...value.totals, games_started: 1 } },
    { ...value, scores: { ...value.scores, average: 0 } },
    { ...played, distribution: value.distribution },
    { ...played, scores: { ...played.scores, average: 501 } },
    { ...value, play_date: '2026-02-30' },
    { ...value, play_date: '2026-11-08' },
    { ...value, totals: { ...value.totals, guest_players: -1 } },
  ]) expect(() => parseDashboard(bad)).toThrow()
})
it('beş soruyu sıralı ve sınırlı alır; başarı sayısını veya puanı şişiremez', () => {
  const value = empty()
  const questions = Array.from({ length: 5 }, (_, index) => ({ position: index + 1, prompt: 'Sentetik soru', started: 0, finalized: 0, goals: 0, points: 0, average: null }))
  expect(parseDashboard({ ...value, questions }).questions).toHaveLength(5)
  for (const bad of [questions.slice(0, 4), [...questions.slice(1), questions[0]], questions.map(q => ({ ...q, goals: 1 })), questions.map(q => ({ ...q, average: 100 }))]) {
    expect(() => parseDashboard({ ...value, questions: bad })).toThrow()
  }
})
