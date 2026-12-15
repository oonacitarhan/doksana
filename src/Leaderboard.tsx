import{useEffect,useState}from'react'
import type{FormEvent}from'react'
import{formatTurkishDay,istanbulDay,shiftDay}from'../shared/day'
import{parseLeaderboard,parseMyRank}from'../shared/leaderboard'
import type{Leaderboard as Board,MyRank,RankRow}from'../shared/leaderboard'
import{request,ApiError}from'./api'
import'./leaderboard.css'
function medalForRank(rank:number){
  return rank===1?'🥇':rank===2?'🥈':rank===3?'🥉':''
}
export function LeaderboardHeading({playDate,today}:{playDate:string|null;today:string|null}){
  const label=!playDate||!today||playDate===today?'Bugünün':formatTurkishDay(playDate)
  return<h1 id="leaderboard-title">{label} <br/><em>skor tabelası.</em></h1>
}
export function LeaderboardDateControls({date,today,busy,canPrev,canNext,onDateChange,onSubmit,onStep,onToday}:{
  date:string;today:string;busy:boolean;canPrev:boolean;canNext:boolean;
  onDateChange:(value:string)=>void;onSubmit:(event:FormEvent)=>void;onStep:(delta:-1|1)=>void;onToday:()=>void
}){
  return<form className="rank-date" onSubmit={onSubmit}>
    <button type="button" className="rank-step" disabled={busy||!canPrev} onClick={()=>onStep(-1)}>← Önceki gün</button>
    <label htmlFor="rank-day">Gün</label>
    <input id="rank-day" type="date" required value={date} max={today||undefined} onChange={event=>onDateChange(event.target.value)} disabled={busy}/>
    <button disabled={busy} type="submit">Göster</button>
    <button type="button" disabled={busy} onClick={onToday}>Bugün</button>
    <button type="button" className="rank-step" disabled={busy||!canNext} onClick={()=>onStep(1)}>Sonraki gün →</button>
  </form>
}
export function RankTable({entries,ownNickname=null}:{entries:RankRow[];ownNickname?:string|null}){
  return<div className="rank-scroll"><table className="rank-table"><caption>En fazla 50 oyuncu · Eşit puan, eşit sıra</caption>
    <thead><tr><th scope="col">Sıra</th><th scope="col">Takma ad</th><th scope="col" className="rank-num">Doksana</th><th scope="col" className="rank-num">Puan</th></tr></thead>
    <tbody>{entries.map(row=>{
      const medal=medalForRank(row.rank),isOwn=ownNickname!==null&&row.nickname===ownNickname
      return<tr key={row.nickname} className={isOwn?'rank-own':undefined} aria-current={isOwn?'true':undefined}>
        <td className="rank-pos">{medal&&<span className="rank-medal" aria-hidden="true">{medal}</span>}{row.rank}</td>
        <th scope="row">{row.nickname}</th>
        <td className="rank-num">{row.doksana_goals}</td>
        <td className="rank-num">{row.total_points} / 500</td>
      </tr>
    })}</tbody></table></div>
}
export function MyRankCard({ownBusy,ownError,mine}:{ownBusy:boolean;ownError:string;mine:MyRank|null}){
  return<section className="my-rank" aria-labelledby="my-rank-title"><h2 id="my-rank-title">Senin sıran</h2>
    {ownBusy?<p>Kontrol ediliyor…</p>:ownError?<p role="status">{ownError}</p>:mine?.eligible?<p><strong>{mine.rank}. sıra</strong> · {mine.nickname} · {mine.total_points} / 500 · {mine.doksana_goals} doksana</p>:mine?<p>{mine.reason==='nickname'?<>Listeye katılmak için <a href="/hesap">takma adını seç</a>.</>:mine.reason==='not_finished'?'Bu günün resmî turunu tamamladığında sıran burada görünür.':'Bu sonuç kamu sıralamasına dahil değil.'}</p>:<p>Kendi sıran için <a href="/hesap">Google ile giriş yap</a>.</p>}
  </section>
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
  const today=board?istanbulDay(board.server_now):''
  function reload(event?:FormEvent){event?.preventDefault();setBusy(true);setSelected(date);setRevision(n=>n+1)}
  function stepDay(delta:-1|1){
    if(!board||(delta>0&&board.play_date>=today))return
    const target=shiftDay(board.play_date,delta)
    setBusy(true);setDate(target);setSelected(target);setRevision(n=>n+1)
  }
  return<section className="leaderboard" aria-labelledby="leaderboard-title"><p className="eyebrow">GÜNLÜK FUTBOL HAFIZASI</p>
    <LeaderboardHeading playDate={board?.play_date??null} today={today||null}/>
    <LeaderboardDateControls date={date} today={today} busy={busy} canPrev={Boolean(board)} canNext={Boolean(board&&board.play_date<today)}
      onDateChange={setDate} onSubmit={reload} onStep={stepDay} onToday={()=>{setBusy(true);setSelected('');setRevision(n=>n+1)}}/>
    {busy&&<p role="status">Sıralama yükleniyor…</p>}{error&&<p role="alert">{error}</p>}
    {!busy&&board&&!error&&(!board.available?<p>{board.reason==='demo'?'Sentetik denemeler kamu sıralamasına eklenmez.':'Bu gün için yayımlanmış sıralama yok.'}</p>:!board.ready?<p>Gün sonu sonuçları kesinleştiriliyor. Yeniden yükleyebilirsin.</p>:<>
      <p>{board.total_players} uygun resmî sonuç. Aynı puan aynı sırayı paylaşır; hız eşitliği bozmaz.</p>
      {board.entries.length?<RankTable entries={board.entries} ownNickname={mine?.eligible?mine.nickname:null}/>:<p>Henüz uygun bir resmî sonuç yok.</p>}
      <MyRankCard ownBusy={ownBusy} ownError={ownError} mine={mine}/></>)}
    {!busy&&<button type="button" onClick={()=>reload()}>Sıralamayı yeniden yükle</button>}
    <p className="rank-note">Yalnız Google hesabı ve seçilmiş takma adı olanların resmî sonuçları listelenir. Antrenmanlar dahil değildir. Eşit puanlı adların alfabetik görünümü sıralarını değiştirmez.</p>
  </section>
}
