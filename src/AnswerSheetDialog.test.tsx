import { beforeEach, describe, expect, it, vi } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import AnswerSheetDialog from './AnswerSheetDialog'
import {
  clearRoundAnswerCache,
  fetchRoundAnswers,
  handleDialogKeyDown,
} from './answerSheet'
import { parseRoundAnswerReveal } from '../shared/game'
import type { RoundAnswerReveal } from '../shared/game'

const roundId = '00000000-0000-4000-8000-000000000001'
const otherRoundId = '00000000-0000-4000-8000-000000000002'

function makeReveal(overrides: Partial<RoundAnswerReveal> = {}): RoundAnswerReveal {
  const locked = overrides.top_tier_locked ?? true
  return {
    round_id: roundId,
    mode: 'official',
    play_date: '2026-11-16',
    top_tier_locked: locked,
    top_tier_count: 6,
    unlocks_at: locked ? '2026-11-16T21:00:00Z' : null,
    server_now: '2026-11-16T12:00:00Z',
    questions: [
      {
        position: 1,
        prompt: 'Birinci sentetik soru metni',
        player_answer: 'İlhan Mansız',
        player_tier: 4,
        top_tier_count: 2,
        answers: [
          ...(locked ? [] : [
            { display_name: 'Arda Güler', tier: 5, points: 100, player_answer: false },
            { display_name: 'Hakan Şükür', tier: 5, points: 100, player_answer: false },
          ]),
          { display_name: 'İlhan Mansız', tier: 4, points: 80, player_answer: true },
          { display_name: 'Arda Turan', tier: 2, points: 40, player_answer: false },
          { display_name: 'Rüştü Reçber', tier: 1, points: 20, player_answer: false },
        ],
      },
      {
        position: 2,
        prompt: 'İkinci sentetik soru metni',
        player_answer: 'Arda Güler',
        player_tier: 5,
        top_tier_count: 2,
        answers: [
          { display_name: 'Arda Güler', tier: 5, points: 100, player_answer: true },
          ...(locked ? [] : [{ display_name: 'Nihat Kahveci', tier: 5, points: 100, player_answer: false }]),
          { display_name: 'Rüştü Reçber', tier: 2, points: 40, player_answer: false },
        ],
      },
      ...[3, 4, 5].map((position) => ({
        position,
        prompt: `${position}. sentetik soru metni`,
        player_answer: null,
        player_tier: null,
        top_tier_count: position === 5 ? 0 : 1,
        answers: [
          ...(locked || position === 5 ? [] : [{ display_name: `Yüzlük ${position}`, tier: 5, points: 100, player_answer: false }]),
          { display_name: `Oyuncu ${position}`, tier: 2, points: 40, player_answer: false },
        ],
      })),
    ],
    ...overrides,
  }
}

beforeEach(() => {
  clearRoundAnswerCache()
})

describe('parseRoundAnswerReveal', () => {
  it('geçerli kilitli ve açık cevap havuzu yanıtlarını doğrular; bilinmeyen alanları ayıklar', () => {
    const raw = {
      ...makeReveal({ top_tier_locked: true }),
      questions: makeReveal({ top_tier_locked: true }).questions.map((q) => ({
        ...q,
        scope_note: 'K49 kapsam notu sızmamalı',
      })),
    }
    const parsed = parseRoundAnswerReveal(raw)
    expect(parsed.top_tier_locked).toBe(true)
    expect(parsed.top_tier_count).toBe(6)
    expect(parsed.questions[0]).not.toHaveProperty('scope_note')

    const unlocked = parseRoundAnswerReveal(makeReveal({ top_tier_locked: false, unlocks_at: null }))
    expect(unlocked.top_tier_locked).toBe(false)
    expect(unlocked.unlocks_at).toBeNull()
  })

  it('kilitli yanıt içinde oyuncunun bulmadığı 100 puanlık cevap varsa reddeder', () => {
    const leaked = makeReveal({ top_tier_locked: true })
    leaked.questions[0].answers.unshift({
      display_name: 'Sızan Yüzlük',
      tier: 5,
      points: 100,
      player_answer: false,
    })
    expect(() => parseRoundAnswerReveal(leaked)).toThrow(/100 puanlık/)
  })

  it('kilitli iken unlocks_at eksikliğini veya açık iken unlocks_at varlığını reddeder', () => {
    expect(() => parseRoundAnswerReveal(makeReveal({ top_tier_locked: true, unlocks_at: null }))).toThrow()
    expect(() => parseRoundAnswerReveal(makeReveal({ top_tier_locked: false, unlocks_at: '2026-11-16T21:00:00Z' }))).toThrow()
  })
})

describe('fetchRoundAnswers önbelleği', () => {
  it('aynı tur için ağı yalnız bir kez çağırır; farklı turda ayrı istek atar', async () => {
    const reveal1 = makeReveal({ round_id: roundId })
    const reveal2 = makeReveal({ round_id: otherRoundId, top_tier_locked: false, unlocks_at: null })
    const fetcher = vi.fn(async (path: string) => ({
      value: path.includes(otherRoundId) ? reveal2 : reveal1,
      elapsed: 12,
    }))

    const first = await fetchRoundAnswers(roundId, fetcher)
    const second = await fetchRoundAnswers(roundId, fetcher)
    expect(first).toEqual(reveal1)
    expect(second).toBe(first)
    expect(fetcher).toHaveBeenCalledTimes(1)

    const other = await fetchRoundAnswers(otherRoundId, fetcher)
    expect(other).toEqual(reveal2)
    expect(fetcher).toHaveBeenCalledTimes(2)
  })

  it('başarısız isteği önbelleğe almaz; tekrar denemede yeniden çağırır', async () => {
    const reveal = makeReveal()
    const fetcher = vi.fn()
      .mockRejectedValueOnce(new Error('Ağ hatası'))
      .mockResolvedValueOnce({ value: reveal, elapsed: 10 })

    await expect(fetchRoundAnswers(roundId, fetcher)).rejects.toThrow('Ağ hatası')
    const retried = await fetchRoundAnswers(roundId, fetcher)
    expect(retried).toEqual(reveal)
    expect(fetcher).toHaveBeenCalledTimes(2)
  })
})

describe('AnswerSheetDialog görünümü ve klavye gezinmesi', () => {
  it('aynı gün kilitli kademeyi 100’den 20’ye sıralar, oyuncu cevabını vurgular ve kilit bildirimini gösterir', () => {
    const markup = renderToStaticMarkup(
      <AnswerSheetDialog
        roundId={roundId}
        initialPosition={1}
        onClose={() => undefined}
        initialReveal={makeReveal({ top_tier_locked: true })}
      />,
    )
    expect(markup).toContain('role="dialog"')
    expect(markup).toContain('aria-modal="true"')
    expect(markup).toContain('Birinci sentetik soru metni')
    expect(markup).toContain('2 adet 100 puanlık cevap 00.00’da (İstanbul) açılır.')
    expect(markup).toContain('data-player-answer="true"')
    expect(markup).toContain('Senin cevabın')
    expect(markup).not.toContain('Arda Güler')
    expect(markup.indexOf('data-tier="5"')).toBeLessThan(markup.indexOf('data-tier="4"'))
    expect(markup.indexOf('data-tier="4"')).toBeLessThan(markup.indexOf('data-tier="2"'))
    expect(markup.indexOf('data-tier="2"')).toBeLessThan(markup.indexOf('data-tier="1"'))
  })

  it('oyuncunun kendi 100 puanlık cevabını kilitli kademede gösterir ve kalan sayıyı bildirir', () => {
    const markup = renderToStaticMarkup(
      <AnswerSheetDialog
        roundId={roundId}
        initialPosition={2}
        onClose={() => undefined}
        initialReveal={makeReveal({ top_tier_locked: true })}
      />,
    )
    expect(markup).toContain('Arda Güler')
    expect(markup).toContain('Senin cevabın')
    expect(markup).toContain('Diğer 1 adet 100 puanlık cevap 00.00’da (İstanbul) açılır.')
    expect(markup).not.toContain('Nihat Kahveci')
  })

  it('açık cevap havuzunda tüm 100 puanlık cevapları kilit bildirimi olmadan gösterir', () => {
    const markup = renderToStaticMarkup(
      <AnswerSheetDialog
        roundId={roundId}
        initialPosition={1}
        onClose={() => undefined}
        initialReveal={makeReveal({ top_tier_locked: false, unlocks_at: null })}
      />,
    )
    expect(markup).toContain('Arda Güler')
    expect(markup).toContain('Hakan Şükür')
    expect(markup).not.toContain('00.00’da (İstanbul) açılır')
  })

  it('Escape tuşuyla kapatır ve Tab/Shift+Tab odağını iletişim kutusu içinde döndürür', () => {
    const onClose = vi.fn()
    const first = { focus: vi.fn() } as unknown as HTMLElement
    const last = { focus: vi.fn() } as unknown as HTMLElement
    const container = {
      querySelectorAll: () => [first, last],
      contains: (node: Element | null) => node === first || node === last,
    } as unknown as HTMLElement

    const escPrevent = vi.fn()
    handleDialogKeyDown({ key: 'Escape', shiftKey: false, preventDefault: escPrevent }, container, first, onClose)
    expect(escPrevent).toHaveBeenCalledTimes(1)
    expect(onClose).toHaveBeenCalledTimes(1)

    const tabForwardPrevent = vi.fn()
    handleDialogKeyDown({ key: 'Tab', shiftKey: false, preventDefault: tabForwardPrevent }, container, last, onClose)
    expect(tabForwardPrevent).toHaveBeenCalledTimes(1)
    expect(first.focus).toHaveBeenCalledTimes(1)

    const tabBackPrevent = vi.fn()
    handleDialogKeyDown({ key: 'Tab', shiftKey: true, preventDefault: tabBackPrevent }, container, first, onClose)
    expect(tabBackPrevent).toHaveBeenCalledTimes(1)
    expect(last.focus).toHaveBeenCalledTimes(1)
  })
})
