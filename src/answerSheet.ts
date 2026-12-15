import { request } from './api'
import { parseRoundAnswerReveal } from '../shared/game'
import type { RoundAnswerReveal } from '../shared/game'

const roundAnswerCache = new Map<string, RoundAnswerReveal>()
const inFlightRequests = new Map<string, Promise<RoundAnswerReveal>>()

export function clearRoundAnswerCache() {
  roundAnswerCache.clear()
  inFlightRequests.clear()
}

export function getCachedRoundAnswers(roundId: string): RoundAnswerReveal | null {
  return roundAnswerCache.get(roundId) ?? null
}

export async function fetchRoundAnswers(
  roundId: string,
  fetcher: typeof request = request,
): Promise<RoundAnswerReveal> {
  const cached = roundAnswerCache.get(roundId)
  if (cached) return cached
  const existing = inFlightRequests.get(roundId)
  if (existing) return existing
  const pending = fetcher(`/api/turlar/${roundId}/cevaplar`)
    .then((response) => {
      const parsed = parseRoundAnswerReveal(response.value)
      roundAnswerCache.set(roundId, parsed)
      return parsed
    })
    .finally(() => {
      inFlightRequests.delete(roundId)
    })
  inFlightRequests.set(roundId, pending)
  return pending
}

export function handleDialogKeyDown(
  event: Pick<KeyboardEvent, 'key' | 'shiftKey' | 'preventDefault'>,
  container: Pick<HTMLElement, 'querySelectorAll' | 'contains'> | null,
  activeElement: Element | null,
  onClose: () => void,
) {
  if (event.key === 'Escape') {
    event.preventDefault()
    onClose()
    return
  }
  if (event.key !== 'Tab' || !container) return
  const items = Array.from(
    container.querySelectorAll<HTMLElement>(
      'button:not([disabled]), [href], input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])',
    ),
  )
  if (items.length === 0) return
  const first = items[0]
  const last = items[items.length - 1]
  if (event.shiftKey) {
    if (activeElement === first || !container.contains(activeElement)) {
      event.preventDefault()
      last.focus()
    }
  } else if (activeElement === last || !container.contains(activeElement)) {
    event.preventDefault()
    first.focus()
  }
}
