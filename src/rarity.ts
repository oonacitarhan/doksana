export const rarityLevels = [
  { tier: 1, points: 20, label: 'Yaygın', color: '#7ce0cf', emoji: '🟩' },
  { tier: 2, points: 40, label: 'Az bilinen', color: '#53d6f4', emoji: '🟦' },
  { tier: 3, points: 60, label: 'Nadir', color: '#bba0ff', emoji: '🟪' },
  { tier: 4, points: 80, label: 'Çok nadir', color: '#ff9ed5', emoji: '🟥' },
  { tier: 5, points: 100, label: 'En nadir', color: '#ffd166', emoji: '🟨' },
] as const

export const missedColor = '#718598'
export const missedEmoji = '⬛'

export function rarityLevel(tier: number) {
  const level = rarityLevels[tier - 1]
  if (!Number.isInteger(tier) || !level) throw new Error('Geçersiz nadirlik seviyesi.')
  return level
}

export function rarityColor(tier: number | null): string {
  return tier === null ? missedColor : rarityLevel(tier).color
}

export function rarityEmoji(tier: number | null): string {
  return tier === null ? missedEmoji : rarityLevel(tier).emoji
}
