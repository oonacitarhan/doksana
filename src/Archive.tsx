import { useEffect, useRef, useState } from 'react'
import { parseArchive } from '../shared/archive'
import type { ArchiveDay, ArchivePage } from '../shared/archive'
import { parseGameState } from '../shared/game'
import './archive.css'
import { request, ApiError } from './api'
const dateLabel = (day: string) => new Intl.DateTimeFormat('tr-TR', {dateStyle:'long',timeZone:'Europe/Istanbul'}).format(new Date(`${day}T12:00:00Z`))
export default function Archive() {
  const [days,setDays]=useState<ArchiveDay[]>([])
  const [page,setPage]=useState<ArchivePage|null>(null)
  const [busy,setBusy]=useState(true)
  const [opening,setOpening]=useState<string|null>(null)
  const [message,setMessage]=useState('')
  const [login,setLogin]=useState(false)
  const [revision,setRevision]=useState(0)
  const [retryDays,setRetryDays]=useState<string[]>([])
  const pending=useRef(new Map<string,string>())
  const alive=useRef(true)
  useEffect(()=>{
    let active=true; alive.current=true
    request('/api/arsiv',undefined,15000).then(({value})=>parseArchive(value)).then(data=>{
      if(active){setDays(data.days);setPage(data);setLogin(false);setMessage('')}
    }).catch((error:unknown)=>{
      if(active){setLogin(error instanceof ApiError&&error.status===401);setMessage(error instanceof Error?error.message:'Arşiv yüklenemedi.')}
    }).finally(()=>{if(active)setBusy(false)})
    return()=>{active=false;alive.current=false}
  },[revision])
  async function more() {
    if(!page?.next_before||busy)return
    setBusy(true);setMessage('')
    try {
      const data=parseArchive((await request(`/api/arsiv?before=${page.next_before}`,undefined,15000)).value)
      if(!alive.current)return
      setDays(current=>Array.from(new Map([...current,...data.days].map(day=>[day.play_date,day])).values()));setPage(data)
    } catch(error){if(alive.current)setMessage(error instanceof Error?error.message:'Arşiv yüklenemedi.')}
    finally{if(alive.current)setBusy(false)}
  }
  async function practice(day: string) {
    if(opening)return
    setOpening(day);setMessage('')
    const requestId=pending.current.get(day)??crypto.randomUUID();pending.current.set(day,requestId)
    try{
      const state=parseGameState((await request(`/api/arsiv/${day}/turlar`,{requestId},15000)).value)
      if(state.mode!=='practice'||state.play_date!==day)throw new Error('Antrenman yanıtı geçersiz.')
      if(alive.current)window.location.assign(`/arsiv/tur/${state.id}`)
    }catch(error){if(alive.current){setMessage(error instanceof Error?error.message:'Tur açılamadı. Aynı isteği yeniden deneyebilirsin.');setRetryDays(current=>current.includes(day)?current:[...current,day])}}
    finally{if(alive.current)setOpening(null)}
  }
  return <section className="archive" aria-labelledby="archive-title">
    <p className="eyebrow">FUTBOL HAFIZASINA ANTRENMAN</p><h1 id="archive-title">Geçmiş maçlar.<br/><em>Yeni denemeler.</em></h1>
    <p>Her tekrar ayrı bir antrenman. Resmî sonucun değişmez.<br/>Her soruyu sen başlatırsın; soru başına 30 saniyen var.</p>
    {busy&&!page&&<p role="status">Geçmiş günler yükleniyor…</p>}
    {message&&<p role="alert">{message}</p>}
    {login?<p>Arşive erişmek için <a href="/hesap">Google ile giriş yap</a>.</p>:<>
      {!busy&&page&&days.length===0&&<p>Henüz bitmiş bir yayın günü yok. İlk maç gününden sonra burada olacak.</p>}
      <ol className="archive-days">{days.map(day=><li key={day.play_date}>
        <header><h2><time dateTime={day.play_date}>{dateLabel(day.play_date)}</time></h2>{day.is_demo&&<span className="badge">SENTETİK DENEME</span>}</header>
        <dl>{([['Resmî sonuç',day.official_result],['Son antrenman',day.last_practice],['En iyi antrenman',day.best_practice]] as const).map(([label,result])=><div key={label}>
          <dt>{label}</dt><dd>{result?`${result.total_points} / 500`:'—'}</dd>
        </div>)}</dl>
        <div className="archive-actions">
          {day.active_round_id&&<a className="continue-practice" href={`/arsiv/tur/${day.active_round_id}`}>Yarım antrenmana devam et</a>}
          <button className="btn-primary" type="button" disabled={opening!==null} aria-busy={opening===day.play_date||undefined} onClick={()=>void practice(day.play_date)}>
            {opening===day.play_date?'Tur açılıyor…':retryDays.includes(day.play_date)?'Aynı açma isteğini yeniden dene':'Yeni antrenman'}
          </button>
        </div>
      </li>)}</ol>
      {page?.next_before&&<button className="btn-secondary" type="button" disabled={busy} aria-busy={busy||undefined} onClick={()=>void more()}>{busy?'Yükleniyor…':'Daha eski günler'}</button>}
      {message&&!busy&&<button className="btn-secondary" type="button" onClick={()=>{setBusy(true);setRevision(value=>value+1)}}>Listeyi yeniden yükle</button>}
    </>}
    <p className="archive-note">Yalnız İstanbul’da günü bitmiş yayınlar açılır. Son ve en iyi antrenman özetlerin hesabın boyunca saklanır. Normalize gönderimler 30 gün sonra silinir; daha eski içerik düzeltmelerinde bütün yanlış denemeler yeniden değerlendirilemez.</p>
    <a href="/">Bugünün maçına dön →</a>
  </section>
}
