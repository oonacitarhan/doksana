type RarityMeterProps = {
  tier: number
  label: string
  points: number
}

export default function RarityMeter({ tier, label, points }: RarityMeterProps) {
  return (
    <div
      className="rarity-meter"
      role="meter"
      aria-label="Cevap nadirliği"
      aria-valuemin={1}
      aria-valuemax={5}
      aria-valuenow={tier}
      aria-valuetext={`${label}, ${points} puan`}
    >
      {[1, 2, 3, 4, 5].map(segment => (
        <span key={segment} aria-hidden="true" data-lit={segment <= tier} />
      ))}
    </div>
  )
}
