export const rarityLevels = [
  { tier: 1, points: 20, label: 'Yaygın', zone: 'Ortaya', color: '#7ce0cf' },
  { tier: 2, points: 40, label: 'Az bilinen', zone: 'Açığa', color: '#53d6f4' },
  { tier: 3, points: 60, label: 'Nadir', zone: 'Köşeye', color: '#bba0ff' },
  { tier: 4, points: 80, label: 'Çok nadir', zone: 'Direk dibine', color: '#ff9ed5' },
  { tier: 5, points: 100, label: 'En nadir', zone: 'Doksana', color: '#ffd166' },
] as const

export function rarityLevel(tier: number) {
  const level = rarityLevels[tier - 1]
  if (!Number.isInteger(tier) || !level) throw new Error('Geçersiz nadirlik seviyesi.')
  return level
}
