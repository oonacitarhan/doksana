import { useEffect, useState } from 'react'
import { parseDashboard, type Dashboard } from '../../shared/dashboard'
import { request } from '../api'

const formatter = new Intl.NumberFormat('tr-TR', { maximumFractionDigits: 2 })
const number = (value: number | null) => value === null ? '—' : formatter.format(value)
const rate = (part: number, total: number) => total ? `%${number(part / total * 100)}` : '—'
function Metric({ label, value, detail }: { label: string; value: number | null; detail: string }) {
  return <div className="dashboard-metric"><dt>{label}</dt><dd><strong>{number(value)}</strong><span>{detail}</span></dd></div>
}

export default function DashboardPanel({ revision }: { revision: number }) {
  const [day, setDay] = useState(''), [refresh, setRefresh] = useState(0)
  const [result, setResult] = useState<{ key: string; data?: Dashboard; error?: string } | null>(null)
  const key = `${day}:${revision}:${refresh}`
  useEffect(() => {
    let active = true
    request('/api/yonetim/dashboard' + (day ? `?day=${encodeURIComponent(day)}` : '')).then(({ value }) => {
      const data = parseDashboard(value)
      if (active) setResult({ key, data })
    }).catch(() => {
      if (active) setResult({ key, error: 'Gösterge paneli alınamadı. Tarihi, bağlantını ve yönetici yetkini kontrol et.' })
    })
    return () => { active = false }
  }, [day, key])
  const data = result?.key === key ? result.data : undefined
  const error = result?.key === key ? result.error : undefined
  const busy = !data && !error
  const d = data?.daily
  const largestBand = Math.max(1, ...(data?.distribution.map(b => b.count) ?? []))
  return <section className="dashboard" aria-labelledby="dashboard-title" aria-busy={busy}>
    <div className="dashboard-heading"><div><h2 id="dashboard-title">Genel bakış</h2><p>Oyuncular, maçlar ve günlük performans.</p></div>
      <div className="dashboard-controls">
        <label>İstatistik tarihi<input type="date" value={day || data?.play_date || ''} max={result?.data?.today} onChange={e => setDay(e.target.value)} /></label>
        <button className="btn-secondary" onClick={() => setDay('')} disabled={!day}>Bugüne dön</button>
        <button className="btn-secondary" onClick={() => setRefresh(n => n + 1)} disabled={busy} aria-busy={busy || undefined}>İstatistikleri yenile</button>
      </div>
    </div>
    {busy ? <p role="status">İstatistikler yükleniyor…</p> : error ? <p role="alert">{error}</p> : data && d && <>
      <p className="dashboard-updated">{data.play_date === data.today ? 'Bugün' : data.play_date} · İstanbul saati · Son güncelleme {new Date(data.checked_at).toLocaleString('tr-TR', { timeZone: 'Europe/Istanbul' })}</p>
      <dl className="dashboard-metrics">
        <Metric label="Mevcut kullanıcı kimliği" value={data.totals.registered_users + data.totals.guest_players} detail={`${number(data.totals.registered_users)} kayıtlı · ${number(data.totals.guest_players)} misafir`} />
        <Metric label="Toplam kayıtlı kullanıcı" value={data.totals.registered_users} detail="Mevcut Google hesapları · tüm tarihler" />
        <Metric label="Günün oyuncuları" value={d.registered_players + d.guest_players} detail={`${number(d.registered_players)} kayıtlı · ${number(d.guest_players)} misafir`} />
        <Metric label="Yeni kayıtlar" value={d.new_registrations} detail="Seçilen gün ilk kez hesap oluşturanlar" />
        <Metric label="Toplam oynanan oyun" value={data.totals.games_started} detail={`${number(data.totals.official_started)} resmî · ${number(data.totals.practice_started)} antrenman · mevcut kayıtlar`} />
        <Metric label="Günlük oyunu açan" value={d.opened} detail={`${number(d.opened - d.started)} oyuncu soru başlatmadı`} />
        <Metric label="Günlük oyuna başlayan" value={d.started} detail={`${number(d.practice_started)} yeni arşiv antrenmanı ayrıca başlatıldı`} />
        <Metric label="Günlük oyunu tamamlayan" value={d.completed} detail={`${rate(d.completed, d.started)} tamamlama · ${number(d.in_progress)} devam eden`} />
      </dl>

      <section className="dashboard-section" aria-labelledby="daily-scores-title">
        <h3 id="daily-scores-title">Günün puanları</h3><p>Yalnız tamamlanmış resmî oyunlar. Devam eden oyunlar ortalamaya katılmaz.</p>
        <dl className="dashboard-score-summary">
          <Metric label="Ortalama puan" value={data.scores.average} detail="500 üzerinden" />
          <Metric label="En yüksek puan" value={data.scores.maximum} detail="500 üzerinden" />
          <Metric label="En düşük puan" value={data.scores.minimum} detail="500 üzerinden" />
          <Metric label="Toplam puan" value={data.scores.total} detail={`${number(d.completed)} tamamlanmış oyun`} />
        </dl>
        {!d.completed && <p className="dashboard-empty">Bu gün için tamamlanmış bir oyun yok.</p>}
        <h4>Puan dağılımı</h4>
        <ul className="dashboard-bars" aria-label="Tamamlanan oyunların puan dağılımı">{data.distribution.map(b => <li key={b.label}>
          <span>{b.label} puan</span><span className="dashboard-bar-track" aria-hidden="true"><span style={{ width: `${b.count / largestBand * 100}%` }} /></span><strong>{number(b.count)} oyun</strong>
        </li>)}</ul>
      </section>

      <section className="dashboard-section" aria-labelledby="question-stats-title">
        <h3 id="question-stats-title">Soru başına performans</h3>
        <p>En az bir soruya başlayanların resmî oyunları. Başarı ve ortalama, sonucu kesinleşmiş sorular üzerinden hesaplanır; başlanmadan kapanan sorular da 0 puandır.</p>
        {!data.questions.length ? <p className="dashboard-empty">Bu tarihte yayımlanmış gerçek bir beşli yok.</p> : <div className="dashboard-table-wrap" role="region" aria-label="Soru performansı tablosu; dar ekranda yatay kaydırılabilir" tabIndex={0}>
          <table className="dashboard-table"><caption>Seçilen günün beş sorusu</caption><thead><tr><th scope="col">Soru</th><th scope="col">Başlatan</th><th scope="col">Kesinleşen</th><th scope="col">Gol</th><th scope="col">Başarı</th><th scope="col">Ort. puan</th></tr></thead>
            <tbody>{data.questions.map(q => <tr key={q.position}><th scope="row"><span>{q.position}. soru</span><small>{q.prompt}</small></th>
              <td>{number(q.started)}</td><td>{number(q.finalized)}</td><td>{number(q.goals)}</td><td>{rate(q.goals, q.finalized)}</td><td>{number(q.average)}<small> / 100</small></td></tr>)}</tbody>
          </table>
        </div>}
      </section>

      <details className="dashboard-definitions"><summary>Sayılar nasıl hesaplanıyor?</summary><ul>
        <li>Günün oyuncuları: o günün resmî oyununu açan veya o gün arşiv antrenmanı açan/oynayan farklı kimlikler. Yalnız diğer sayfaları ziyaret edenler ölçülmez.</li>
        <li>Kayıtlı/misafir ayrımı güncel hesap bağlantısına göredir. Hesaba taşınmış bir tur iki kez sayılmaz. Misafir kimliği bir tarayıcıyı temsil eder; gerçek kişi sayısı değildir.</li>
        <li>Oynanan oyun: en az bir sorusu başlatılmış tur. Günlük oyunu açmak, tek başına oynanmış oyun sayılmaz. Sentetik denemeler ve prototipler oyun istatistiklerine katılmaz.</li>
        <li>Misafir verileri son etkinlikten 30 gün sonra silinir. Misafir sayısı ve toplam oyun sayısı mevcut kayıtlardır; silinmiş geçmişi kapsayan ömür boyu sayaçlar değildir. Hesap silme de ilgili kayıtları kaldırır.</li>
        <li>Günlük oyun ve puanlar seçilen yayın gününe, yeni kayıtlar ve arşiv etkinliği İstanbul takvim gününe aittir. Genel toplamlar tarih seçiminden bağımsızdır.</li>
      </ul></details>
    </>}
  </section>
}
