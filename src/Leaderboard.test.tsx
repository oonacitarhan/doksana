import { describe, it, expect } from 'vitest'
import { renderToStaticMarkup } from 'react-dom/server'
import { LeaderboardDateControls, LeaderboardHeading, MyRankCard, RankTable } from './Leaderboard'
import type { RankRow } from '../shared/leaderboard'

const noop = () => {}

describe('Leaderboard görünüm bileşenleri', () => {
  it('1, 1, 3 eşitliğinde madalyaları sıraya göre atar, doksana sütununu ve kendi satır vurgusunu gösterir', () => {
    const entries: RankRow[] = [
      { rank: 1, nickname: 'Ada_1', total_points: 500, doksana_goals: 5 },
      { rank: 1, nickname: 'Bora_1', total_points: 500, doksana_goals: 5 },
      { rank: 3, nickname: 'Cem_1', total_points: 400, doksana_goals: 3 },
      { rank: 4, nickname: 'Deniz_1', total_points: 300, doksana_goals: 1 },
    ]
    const markup = renderToStaticMarkup(<RankTable entries={entries} ownNickname="Cem_1" />)
    expect(markup).toContain('>Doksana<')
    expect(markup.match(/🥇/g)).toHaveLength(2)
    expect(markup).not.toContain('🥈')
    expect(markup.match(/🥉/g)).toHaveLength(1)
    expect(markup).toContain('<tr class="rank-own" aria-current="true">')
    expect(markup.match(/class="rank-own"/g)).toHaveLength(1)
    expect(markup).toContain('<th scope="row">Cem_1</th><td class="rank-num">3</td><td class="rank-num">400 / 500</td>')
  })

  it('ilk 50 dışındaki oyuncu için tabloda satır vurgulamaz; ayrı kartta sırasını ve doksana sayısını gösterir', () => {
    const entries: RankRow[] = [
      { rank: 1, nickname: 'Ada_1', total_points: 500, doksana_goals: 5 },
      { rank: 2, nickname: 'Bora_1', total_points: 400, doksana_goals: 4 },
    ]
    const tableMarkup = renderToStaticMarkup(<RankTable entries={entries} ownNickname="Oyuncu_051" />)
    expect(tableMarkup).not.toContain('rank-own')
    expect(tableMarkup).toContain('🥇')
    expect(tableMarkup).toContain('🥈')

    const cardMarkup = renderToStaticMarkup(
      <MyRankCard ownBusy={false} ownError="" mine={{
        eligible: true, play_date: '2026-11-06', rank: 51, nickname: 'Oyuncu_051', total_points: 200, doksana_goals: 1,
      }} />,
    )
    expect(cardMarkup).toContain('51. sıra')
    expect(cardMarkup).toContain('Oyuncu_051')
    expect(cardMarkup).toContain('200 / 500')
    expect(cardMarkup).toContain('1 doksana')
  })

  it('başlığı bugün ve geçmiş gün için dinamik oluşturur', () => {
    const todayMarkup = renderToStaticMarkup(<LeaderboardHeading playDate="2026-11-06" today="2026-11-06" />)
    expect(todayMarkup).toContain('Bugünün')
    expect(todayMarkup).toContain('skor tabelası.')

    const pastMarkup = renderToStaticMarkup(<LeaderboardHeading playDate="2026-11-05" today="2026-11-06" />)
    expect(pastMarkup).toContain('5 Kasım 2026')
    expect(pastMarkup).toContain('skor tabelası.')
    expect(pastMarkup).not.toContain('Bugünün')
  })

  it('Sonraki gün düğmesini bugünde devre dışı bırakır, geçmiş günde etkinleştirir', () => {
    const onToday = renderToStaticMarkup(
      <LeaderboardDateControls date="2026-11-06" today="2026-11-06" busy={false} canPrev={true} canNext={false}
        onDateChange={noop} onSubmit={noop} onStep={noop} onToday={noop} />,
    )
    expect(onToday).toContain('← Önceki gün')
    expect(onToday).toContain('Sonraki gün →')
    expect(onToday).toMatch(/<button type="button" class="rank-step">← Önceki gün<\/button>/)
    expect(onToday).toMatch(/<button type="button" class="rank-step" disabled="">Sonraki gün →<\/button>/)

    const onPast = renderToStaticMarkup(
      <LeaderboardDateControls date="2026-11-05" today="2026-11-06" busy={false} canPrev={true} canNext={true}
        onDateChange={noop} onSubmit={noop} onStep={noop} onToday={noop} />,
    )
    expect(onPast).toMatch(/<button type="button" class="rank-step">Sonraki gün →<\/button>/)
  })
})
