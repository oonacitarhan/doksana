import{useEffect,useState}from'react'
import{parseCalendar}from'../../shared/admin'
import type{Action,Page,Publication,VersionRow}from'../../shared/admin'
import{request}from'../api'
const phases={draft:'Taslak',scheduled:'Planlandı',live:'Yayında',archive:'Arşiv'}
export default function Calendar({disabled,revision,options,command}:{disabled:boolean;revision:number;options:VersionRow[];command:(a:Action,p:Record<string,unknown>)=>Promise<void>}){
  const[page,setPage]=useState<Page<Publication>|null>(null),[error,setError]=useState(''),[loading,setLoading]=useState(true)
  const[day,setDay]=useState(''),[slots,setSlots]=useState<string[]>(['','','','','']),[demo,setDemo]=useState(true),[scoring,setScoring]=useState('v1')
  const[editing,setEditing]=useState<Publication|null>(null),[cursor,setCursor]=useState<string|null>(null)
  useEffect(()=>{
    let active=true
    request('/api/yonetim/takvim'+(cursor?`?before=${cursor}`:'')).then(({value})=>parseCalendar(value)).then(data=>{if(active){setPage(data);setError('')}}).catch((e:unknown)=>{if(active)setError(e instanceof Error?e.message:'Takvim yüklenemedi.')}).finally(()=>{if(active)setLoading(false)})
    return()=>{active=false}
  },[revision,cursor])
  const choices=new Map(options.map(v=>[v.id,{id:v.id,label:`${v.key} · Sürüm ${v.revision} · ${v.status==='published'?'Kilitli':'Taslak'} · ${v.prompt}`}]))
  for(const p of page?.items??[])for(const q of p.questions)if(!choices.has(q.version_id))choices.set(q.version_id,{id:q.version_id,label:`${q.key} · ${q.prompt}`})
  function edit(p:Publication){setEditing(p);setDay(p.play_date);setSlots(p.questions.map(q=>q.version_id));setDemo(p.is_demo);setScoring(p.scoring_version)}
  return<section><h2>Günlük beşli takvimi</h2><p>Soru listesinden açtığın sürümler seçimlere eklenir. Beş farklı soru seç; yalnız kilitlenmiş sürümler planlanabilir.</p>
    <form onSubmit={e=>{e.preventDefault();void command('schedule',{id:editing?.id??null,expected:editing?.revision??null,day,version_ids:slots,is_demo:demo,scoring_version:scoring})}}>
      <fieldset disabled={disabled}><legend>{editing?`${editing.play_date} taslağını düzenle`:'Yeni günlük taslak'}</legend>
        <label>İstanbul günü<input type="date" required value={day} onChange={e=>setDay(e.target.value)}/></label>
        <label>Puan sürümü adı<input required maxLength={80} value={scoring} onChange={e=>setScoring(e.target.value)}/></label>
        <label className="check"><input type="checkbox" checked={demo} onChange={e=>setDemo(e.target.checked)}/>Sentetik deneme · kamu sıralamasına dahil değil</label>
        {slots.map((slot,n)=><label key={n}>{n+1}. soru<select required value={slot} onChange={e=>setSlots(slots.map((old,i)=>i===n?e.target.value:old))}><option value="">Sürüm seç</option>{Array.from(choices.values()).map(v=><option key={v.id} value={v.id}>{v.label}</option>)}</select></label>)}
        <button type="submit">Beşliyi taslak kaydet</button>{editing&&<button type="button" onClick={()=>{setEditing(null);setDay('');setSlots(['','','','',''])}}>Yeni taslağa geç</button>}
      </fieldset>
    </form>
    <p>Taslak kaydetmek yayına açmaz. Planlama beşliyi kilitler; zamanı gelince otomatik açılır. Geçmiş güne yeni yayın bağlanamaz.</p>
    {loading&&<p role="status">Takvim yükleniyor…</p>}{error&&<p role="alert">{error}</p>}
    {page?.items.map(p=><article key={p.id}><h3>{p.play_date} · {phases[p.phase]}</h3><p>{p.is_demo?'Sentetik deneme':'Resmî yayın'} · {p.scoring_version} · Sürüm {p.revision}</p>
      <ol>{p.questions.map(q=><li key={q.position}>{q.key} · {q.prompt}</li>)}</ol>
      {p.phase==='draft'&&<div className="admin-actions"><button disabled={disabled} onClick={()=>edit(p)}>Taslağı düzenle</button><button disabled={disabled} onClick={()=>void command('plan',{id:p.id,expected:p.revision})}>Beşliyi planla ve kilitle</button></div>}
    </article>)}
    {page?.next&&<button disabled={disabled||loading} onClick={()=>{setLoading(true);setCursor(page.next)}}>Önceki 20 yayın</button>}
    {cursor&&<button disabled={disabled||loading} onClick={()=>{setLoading(true);setCursor(null)}}>En yeni yayınlar</button>}
  </section>
}
