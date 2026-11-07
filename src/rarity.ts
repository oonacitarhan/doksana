export const rarityLevels = [
  { tier: 1, points: 20, label: 'Yaygın', color: '#7ce0cf' },
  { tier: 2, points: 40, label: 'Az bilinen', color: '#53d6f4' },
  { tier: 3, points: 60, label: 'Nadir', color: '#bba0ff' },
  { tier: 4, points: 80, label: 'Çok nadir', color: '#ff9ed5' },
  { tier: 5, points: 100, label: 'En nadir', color: '#ffd166' },
] as const

export function rarityLevel(tier: number) {
  const level = rarityLevels[tier - 1]
  if (!Number.isInteger(tier) || !level) throw new Error('Geçersiz nadirlik seviyesi.')
  return level
}
