import{useEffect,useState}from'react'
import type{FormEvent,ReactNode}from'react'
import{parseLeaderboard,parseMyRank}from'../shared/leaderboard'
import type{Leaderboard as Board,MyRank,RankRow}from'../shared/leaderboard'
import{request,ApiError}from'./api'
import'./leaderboard.css'
export type IneligibleRankReason=Extract<MyRank,{eligible:false}>['reason']
const ineligibleRankMessages:Record<IneligibleRankReason,ReactNode>={
  nickname:<>Listeye katılmak için <a href="/hesap">takma adını seç</a>.</>,
  not_finished:'Bu günün resmî turunu tamamladığında sıran burada görünür.',
  updating:'Sıralama şu anda güncelleniyor. Biraz sonra yeniden yükleyebilirsin.',
  demo:'Deneme maçları kamu sıralamasına dahil değil.',
  unpublished:'Bu gün için yayımlanmış sıralama yok.',
}
export function IneligibleRankNotice({reason}:{reason:IneligibleRankReason}){
  return<p>{ineligibleRankMessages[reason]}</p>
}
export function RankTable({entries}:{entries:RankRow[]}){
  return<div className="rank-scroll"><table className="rank-table"><caption>En fazla 50 oyuncu · Eşit puan, eşit sıra</caption>
    <thead><tr><th scope="col">Sıra</th><th scope="col">Takma ad</th><th scope="col">Puan</th></tr></thead>
    <tbody>{entries.map(row=><tr key={row.nickname}><td>{row.rank}</td><th scope="row">{row.nickname}</th><td>{row.total_points} / 500</td></tr>)}</tbody></table></div>
}
export default function Leaderboard(){
  const[board,setBoard]=useState<Board|null>(null),[mine,setMine]=useState<MyRank|null>(null)
  const[date,setDate]=useState(''),[selected,setSelected]=useState(''),[revision,setRevision]=useState(0)
  const[busy,setBusy]=useState(true),[error,setError]=useState(''),[ownError,setOwnError]=useState(''),[ownBusy,setOwnBusy]=useState(false)
  useEffect(()=>{
    let active=true
    async function load(){
      const data=parseLeaderboard((await request('/api/siralama'+(selected?`?day=${selected}`:''))).value)
      if(!active)return
      setBoard(data);setDate(data.play_date);setError('');setMine(null);setOwnError('');setBusy(false)
      if(!data.available||!data.ready){setOwnBusy(false);return}
      setOwnBusy(true)
      try{const own=parseMyRank((await request(`/api/siralama/ben?day=${data.play_date}`)).value);if(active)setMine(own)}
      catch(error){if(active&&!(error instanceof ApiError&&error.status===401))setOwnError('Kişisel sıran doğrulanamadı. Yeniden yükleyebilirsin.')}
      finally{if(active)setOwnBusy(false)}
    }
    void load().catch((error:unknown)=>{if(active){setError(error instanceof Error?error.message:'Sıralama yüklenemedi.');setBusy(false)}})
    return()=>{active=false}
  },[selected,revision])
  function reload(event?:FormEvent){event?.preventDefault();setBusy(true);setSelected(date);setRevision(n=>n+1)}
  return<section className="leaderboard" aria-labelledby="leaderboard-title"><p className="eyebrow">GÜNLÜK FUTBOL HAFIZASI</p>
    <h1 id="leaderboard-title">Bugünün<br/><em>skor tabelası.</em></h1>
    <form className="rank-date" onSubmit={reload}><label htmlFor="rank-day">Gün</label><input id="rank-day" type="date" required value={date} onChange={event=>setDate(event.target.value)} disabled={busy}/>
      <button disabled={busy} type="submit">Göster</button><button type="button" disabled={busy} onClick={()=>{setBusy(true);setSelected('');setRevision(n=>n+1)}}>Bugün</button></form>
    {busy&&<p role="status">Sıralama yükleniyor…</p>}{error&&<p role="alert">{error}</p>}
    {!busy&&board&&!error&&(!board.available?<p>{board.reason==='demo'?'Deneme maçları kamu sıralamasına eklenmez.':'Bu gün için yayımlanmış sıralama yok.'}</p>:!board.ready?<p>Gün sonu sonuçları kesinleştiriliyor. Yeniden yükleyebilirsin.</p>:<>
      <p>{board.total_players} uygun resmî sonuç. Aynı puan aynı sırayı paylaşır; hız eşitliği bozmaz.</p>
      {board.entries.length?<RankTable entries={board.entries}/>:<p>Henüz uygun bir resmî sonuç yok.</p>}
      <section className="my-rank" aria-labelledby="my-rank-title"><h2 id="my-rank-title">Senin sıran</h2>
        {ownBusy?<p>Kontrol ediliyor…</p>:ownError?<p role="status">{ownError}</p>:mine?.eligible?<p><strong>{mine.rank}. sıra</strong> · {mine.nickname} · {mine.total_points} / 500</p>:mine?<IneligibleRankNotice reason={mine.reason}/>:<p>Kendi sıran için <a href="/hesap">Google ile giriş yap</a>.</p>}
      </section></>)}
    {!busy&&<button type="button" onClick={()=>reload()}>Sıralamayı yeniden yükle</button>}
    <p className="rank-note">Yalnız Google hesabı ve seçilmiş takma adı olanların resmî sonuçları listelenir. Antrenmanlar dahil değildir. Eşit puanlı adların alfabetik görünümü sıralarını değiştirmez.</p>
  </section>
}
