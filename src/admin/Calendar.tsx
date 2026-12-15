import{useEffect,useRef,useState}from'react'
import{loadAllQuestions}from'./options'
import{parseVersionPage}from'../../shared/admin'
import{parseCalendar}from'../../shared/admin'
import type{Action,Page,Publication,VersionRow}from'../../shared/admin'
import{request}from'../api'
const phases={draft:'Taslak',scheduled:'Planlandı',live:'Yayında',archive:'Arşiv'}
export default function Calendar({disabled,revision,options,command}:{disabled:boolean;revision:number;options:VersionRow[];command:(a:Action,p:Record<string,unknown>)=>Promise<void>}){
  const[page,setPage]=useState<Page<Publication>|null>(null),[error,setError]=useState(''),[loading,setLoading]=useState(true)
  const[day,setDay]=useState(''),[slots,setSlots]=useState<string[]>(['','','','','']),[demo,setDemo]=useState(false),[scoring,setScoring]=useState('v1')
  const[editing,setEditing]=useState<Publication|null>(null),[cursor,setCursor]=useState<string|null>(null)
  const form=useRef<HTMLFormElement>(null)
  useEffect(()=>{
    let active=true
    request('/api/yonetim/takvim'+(cursor?`?before=${cursor}`:'')).then(({value})=>parseCalendar(value)).then(data=>{if(active){setPage(data);setError('')}}).catch((e:unknown)=>{if(active)setError(e instanceof Error?e.message:'Takvim yüklenemedi.')}).finally(()=>{if(active)setLoading(false)})
    return()=>{active=false}
  },[revision,cursor])
  const[allOptions,setAllOptions]=useState<VersionRow[]>([]),[optionsRevision,setOptionsRevision]=useState<number|null>(null)
  useEffect(()=>{let active=true;loadAllQuestions<VersionRow>(async cursor=>parseVersionPage((await request('/api/yonetim/sorular'+(cursor?'?after='+encodeURIComponent(cursor):''))).value)).then(items=>{if(active){setAllOptions(items);setOptionsRevision(revision)}}).catch(()=>{if(active)setError('Soru seçenekleri yüklenemedi. Yeniden yükle.')});return()=>{active=false}},[revision])
  const choices=new Map([...allOptions,...options].map(v=>[v.id,{id:v.id,label:`${v.key} · ${v.prompt}`}]))
  for(const p of page?.items??[])for(const q of p.questions)if(!choices.has(q.version_id))choices.set(q.version_id,{id:q.version_id,label:`${q.key} · ${q.prompt}`})
  const replacing=editing!==null&&editing.phase!=='draft'
  // Başarılı komutun ardından eski revizyonla açık formu yeniden göndermeyelim.
  const editedPublication=page?.items.find(p=>p.id===editing?.id)
  const staleEditing=editing!==null&&editedPublication!==undefined&&editedPublication.revision!==editing.revision
  function edit(p:Publication){setEditing(p);setDay(p.play_date);setSlots(p.questions.map(q=>q.version_id));setDemo(p.is_demo);setScoring(p.scoring_version);form.current?.querySelector('select')?.focus()}
  return<section><h2>Günlük beşli takvimi</h2><p>Tüm soru havuzu yüklenir. Beş farklı soru seç; planlama sırasında sorular otomatik sabitlenir.</p>
    <form ref={form} onSubmit={e=>{e.preventDefault();if(replacing&&editing)void command('replace',{id:editing.id,expected:editing.revision,version_ids:slots});else void command('schedule',{id:editing?.id??null,expected:editing?.revision??null,day,version_ids:slots,is_demo:demo,scoring_version:scoring})}}>
      <fieldset disabled={disabled||optionsRevision!==revision||staleEditing}><legend>{editing?`${editing.play_date} ${replacing?'beşlisini değiştir':'taslağını düzenle'}`:'Yeni gün'}</legend>
        <label>Gün<input type="date" required readOnly={replacing} value={day} onChange={e=>setDay(e.target.value)}/></label>
        <label className="check"><input type="checkbox" disabled={replacing} checked={demo} onChange={e=>setDemo(e.target.checked)}/>Sentetik deneme · kamu sıralamasına dahil değil</label>
        {replacing&&<p>Hiçbir oyuncu ilk soruyu başlatmadıysa yeni beşli hemen yayımlanır. Açılmış ama başlamamış turlar da bu soruları kullanır.</p>}
        {slots.map((slot,n)=><label key={n}>{n+1}. soru<select required value={slot} onChange={e=>setSlots(slots.map((old,i)=>i===n?e.target.value:old))}><option value="">Soru seç</option>{Array.from(choices.values()).map(v=><option key={v.id} value={v.id}>{v.label}</option>)}</select></label>)}
        <button className="btn-primary" type="submit">{replacing?'Beşliyi değiştir ve yayımla':'Beşliyi kaydet'}</button>
      </fieldset>
      {editing&&<button className="btn-secondary" type="button" disabled={disabled} onClick={()=>{setEditing(null);setDay('');setSlots(['','','','',''])}}>Yeni taslağa geç</button>}
      {staleEditing&&<p role="status">Takvim güncellendi. Yeniden düzenlemek için aşağıdaki beşliyi seç.</p>}
    </form>
    <p>Taslak kaydetmek yayına açmaz. Planlanan beşli zamanı gelince otomatik açılır. Bugünün veya gelecek günün beşlisi ilk soru başlayana kadar değiştirilebilir.</p>
    {loading&&<p role="status">Takvim yükleniyor…</p>}{error&&<p role="alert">{error}</p>}
    {page?.items.map(p=><article key={p.id}><h3>{p.play_date} · {phases[p.phase]}</h3><p>{p.is_demo?'Sentetik deneme':'Resmî yayın'} · {p.scoring_version} · Sürüm {p.revision}</p>
      <ol>{p.questions.map(q=><li key={q.position}>{q.key} · {q.prompt}</li>)}</ol>
      {p.phase==='draft'&&<div className="admin-actions"><button className="btn-secondary" disabled={disabled} onClick={()=>edit(p)}>Taslağı düzenle</button><button className="btn-primary" disabled={disabled} onClick={()=>void command('plan',{id:p.id,expected:p.revision})}>Beşliyi planla</button></div>}
      {p.phase!=='draft'&&(p.can_replace?<div className="admin-actions"><button className="btn-secondary" disabled={disabled} onClick={()=>edit(p)}>Beşliyi değiştir</button></div>:<p>{p.replacement_blocked_reason??'Bu beşli kilitli. Yeni soruları başka bir güne planlayabilirsin.'}</p>)}
    </article>)}
    {page?.next&&<button className="btn-secondary" disabled={disabled||loading} aria-busy={loading||undefined} onClick={()=>{setLoading(true);setCursor(page.next)}}>Önceki 20 yayın</button>}
    {cursor&&<button className="btn-secondary" disabled={disabled||loading} aria-busy={loading||undefined} onClick={()=>{setLoading(true);setCursor(null)}}>En yeni yayınlar</button>}
  </section>
}
