import type { ShareModel } from './share'
import { rarityColor } from './rarity'

/** Yalnız güvenli paylaşım modelini çizer; soru veya cevap adını kabul etmez. */
export async function resultPng(canvas: HTMLCanvasElement, model: ShareModel): Promise<Blob> {
  canvas.width = 1080; canvas.height = 1920
  const ctx = canvas.getContext('2d')
  if (!ctx) throw new Error('Görsel oluşturulamadı.')
  const background = ctx.createLinearGradient(0, 0, 0, 1920)
  background.addColorStop(0, '#0b1420'); background.addColorStop(1, '#163246')
  ctx.fillStyle = background; ctx.fillRect(0, 0, 1080, 1920)
  const text = (value: string, x: number, y: number, size = 36, color = '#f3f4f6', weight = 500) => {
    ctx.font = `${weight} ${size}px system-ui, sans-serif`; ctx.fillStyle = color; ctx.fillText(value, x, y, 920)
  }
  text('doksana.', 80, 145, 88, '#f3f4f6', 850)
  ctx.fillStyle = '#ffd166'; ctx.fillRect(80, 195, 110, 8)
  text(model.label, 80, 285, 27, '#53d6f4', 700)
  text(model.dateLabel, 80, 345, 42, '#b0c1ce')
  text(String(model.total), 80, 565, 200, '#ffd166', 850)
  text('/ 500 PUAN', 80, 635, 40, '#f3f4f6', 700)
  text(model.band.label.toLocaleUpperCase('tr-TR'), 80, 720, 44, '#53d6f4', 800)
  text(model.percentileLine ?? 'BEŞ PENALTI. BİR FUTBOL HAFIZASI.', 80, 785, 30, '#b0c1ce', 600)
  const left = 80, top = 860, width = 920, height = 380
  ctx.strokeStyle = '#c5d4df'; ctx.lineWidth = 7; ctx.strokeRect(left, top, width, height)
  ctx.strokeStyle = '#466171'; ctx.lineWidth = 1
  for (let x = left + 46; x < left + width; x += 46) { ctx.beginPath(); ctx.moveTo(x, top); ctx.lineTo(x, top + height); ctx.stroke() }
  for (let y = top + 38; y < top + height; y += 38) { ctx.beginPath(); ctx.moveTo(left, y); ctx.lineTo(left + width, y); ctx.stroke() }
  // Aynı hedefteki goller yan yana numaralanır; konumları puanı değiştirmez.
  const groups = new Map<string, number>()
  for (const shot of model.shots) {
    if (shot.x === null || shot.y === null) continue
    const key = `${shot.x}:${shot.y}`; const count = groups.get(key) ?? 0; groups.set(key, count + 1)
    const x = left + (shot.x - 70) / 500 * width + (shot.x > 320 ? -count : count) * 28
    const y = top + (shot.y - 45) / 210 * height
    ctx.beginPath(); ctx.arc(x, y, 17, 0, Math.PI * 2); ctx.fillStyle = rarityColor(shot.tier); ctx.fill()
    text(String(shot.position), x - 10, y + 50, 32, '#ffd166', 800)
  }
  model.shots.forEach((shot, n) => {
    const y = 1365 + n * 76
    ctx.beginPath(); ctx.arc(104, y - 10, 13, 0, Math.PI * 2); ctx.fillStyle = rarityColor(shot.tier); ctx.fill()
    text(`${shot.position}. vuruş`, 140, y, 32)
    text(shot.region, 340, y, 29, '#b0c1ce')
    ctx.textAlign = 'right'; text(`${shot.points} puan`, 1000, y, 32, '#f3f4f6', 700); ctx.textAlign = 'left'
  })
  text('Cevaplar sahada kalsın.', 80, 1810, 29, '#b0c1ce')
  text(model.url, 80, 1875, 30, '#ffd166', 700)
  return new Promise((resolve, reject) => canvas.toBlob((blob) => blob ? resolve(blob) : reject(new Error('PNG oluşturulamadı.')), 'image/png'))
}
