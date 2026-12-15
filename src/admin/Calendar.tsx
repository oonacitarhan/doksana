import{useEffect,useRef,useState}from'react'
import{loadAllQuestions}from'./options'
import{AdminValidationError,parseAdminCommand,parseCalendar,parseVersionPage,toFieldErrors,validateReason}from'../../shared/admin'
import type{Action,Page,Publication,VersionRow}from'../../shared/admin'
import{request}from'../api'
import AdminActionDialog from'./AdminActionDialog'

const phases={draft:'Taslak',scheduled:'Planlandı',live:'Yayında',archive:'Arşiv'}

type CalendarDialog=
  |{kind:'plan';publication:Publication}
  |{kind:'replace';publication:Publication;slots:string[]}

export default function Calendar({disabled,revision,commandSuccessCount=0,options,command}:{disabled:boolean;revision:number;commandSuccessCount?:number;options:VersionRow[];command:(a:Action,p:Record<string,unknown>)=>Promise<boolean|void>}){
  const[page,setPage]=useState<Page<Publication>|null>(null),[error,setError]=useState(''),[loading,setLoading]=useState(true)
  const[day,setDay]=useState(''),[slots,setSlots]=useState<string[]>(['','','','','']),[demo,setDemo]=useState(false),[scoring,setScoring]=useState('v1')
  const[editing,setEditing]=useState<Publication|null>(null),[cursor,setCursor]=useState<string|null>(null)
  const[scheduleReason,setScheduleReason]=useState(''),[fieldErrors,setFieldErrors]=useState<Record<string,string>>({})
  const[dialog,setDialog]=useState<CalendarDialog|null>(null),[dialogReason,setDialogReason]=useState(''),[dialogReasonError,setDialogReasonError]=useState('')
  const[lastSuccessCount,setLastSuccessCount]=useState(commandSuccessCount)
  if(commandSuccessCount!==lastSuccessCount){
    setLastSuccessCount(commandSuccessCount)
    setScheduleReason('')
    setFieldErrors({})
    setDialog(null)
    setDialogReason('')
    setDialogReasonError('')
  }
  const form=useRef<HTMLFormElement>(null)
  useEffect(()=>{
    let active=true
    request('/api/yonetim/takvim'+(cursor?`?before=${cursor}`:'')).then(({value})=>parseCalendar(value)).then(data=>{if(active){setPage(data);setError('')}}).catch((e:unknown)=>{if(active)setError(e instanceof Error?e.message:'Takvim yüklenemedi.')}).finally(()=>{if(active)setLoading(false)})
    return()=>{active=false}
  },[revision,cursor])
  const[allOptions,setAllOptions]=useState<VersionRow[]>([]),[optionsRevision,setOptionsRevision]=useState<number|null>(null)
  useEffect(()=>{let active=true;loadAllQuestions<VersionRow>(async c=>parseVersionPage((await request('/api/yonetim/sorular'+(c?'?after='+encodeURIComponent(c):''))).value)).then(items=>{if(active){setAllOptions(items);setOptionsRevision(revision)}}).catch(()=>{if(active)setError('Soru seçenekleri yüklenemedi. Yeniden yükle.')});return()=>{active=false}},[revision])
  const choices=new Map([...allOptions,...options].map(v=>[v.id,{id:v.id,label:`${v.key} · ${v.prompt}`}]))
  for(const p of page?.items??[])for(const q of p.questions)if(!choices.has(q.version_id))choices.set(q.version_id,{id:q.version_id,label:`${q.key} · ${q.prompt}`})
  const replacing=editing!==null&&editing.phase!=='draft'
  // Başarılı komutun ardından eski revizyonla açık formu yeniden göndermeyelim.
  const editedPublication=page?.items.find(p=>p.id===editing?.id)
  const staleEditing=editing!==null&&editedPublication!==undefined&&editedPublication.revision!==editing.revision
  function clearField(name:string){
    if(name in fieldErrors||'version_ids' in fieldErrors&&name.startsWith('version_ids.')){
      const next={...fieldErrors}
      delete next[name]
      if(name.startsWith('version_ids.'))delete next.version_ids
      setFieldErrors(next)
    }
  }
  function edit(p:Publication){
    setEditing(p);setDay(p.play_date);setSlots(p.questions.map(q=>q.version_id));setDemo(p.is_demo);setScoring(p.scoring_version)
    setFieldErrors({})
    form.current?.querySelector('select')?.focus()
  }
  async function handleFormSubmit(){
    if(replacing&&editing){
      try{
        parseAdminCommand({requestId:crypto.randomUUID(),action:'replace',payload:{id:editing.id,expected:editing.revision,version_ids:slots,reason:'onay'}})
      }catch(err){
        if(err instanceof AdminValidationError){setFieldErrors(toFieldErrors(err));return}
        throw err
      }
      setFieldErrors({})
      setDialogReason('')
      setDialogReasonError('')
      setDialog({kind:'replace',publication:editing,slots:[...slots]})
      return
    }
    try{
      parseAdminCommand({requestId:crypto.randomUUID(),action:'schedule',payload:{id:editing?.id??null,expected:editing?.revision??null,day,version_ids:slots,is_demo:demo,scoring_version:scoring,reason:scheduleReason}})
    }catch(err){
      if(err instanceof AdminValidationError){setFieldErrors(toFieldErrors(err));return}
      throw err
    }
    setFieldErrors({})
    const ok=await command('schedule',{id:editing?.id??null,expected:editing?.revision??null,day,version_ids:slots,is_demo:demo,scoring_version:scoring,reason:scheduleReason})
    if(ok===true)setScheduleReason('')
  }
  function openPlanDialog(p:Publication){
    setDialogReason('')
    setDialogReasonError('')
    setDialog({kind:'plan',publication:p})
  }
  async function confirmDialog(){
    if(!dialog)return
    try{
      validateReason(dialogReason)
    }catch(err){
      setDialogReasonError(err instanceof Error?err.message:'İşlem gerekçesi en az 3 karakter olmalıdır.')
      return
    }
    setDialogReasonError('')
    const ok=dialog.kind==='plan'
      ?await command('plan',{id:dialog.publication.id,expected:dialog.publication.revision,reason:dialogReason})
      :await command('replace',{id:dialog.publication.id,expected:dialog.publication.revision,version_ids:dialog.slots,reason:dialogReason})
    if(ok===true){
      setDialog(null)
      setDialogReason('')
    }
  }
  const fieldError=(name:string)=>fieldErrors[name]?<span className="field-error" role="alert">{fieldErrors[name]}</span>:null
  return<section><h2>Günlük beşli takvimi</h2><p>Tüm soru havuzu yüklenir. Beş farklı soru seç; planlama sırasında sorular otomatik sabitlenir.</p>
    <form ref={form} noValidate onSubmit={e=>{e.preventDefault();void handleFormSubmit()}}>
      <fieldset disabled={disabled||optionsRevision!==revision||staleEditing}><legend>{editing?`${editing.play_date} ${replacing?'beşlisini değiştir':'taslağını düzenle'}`:'Yeni gün'}</legend>
        <label>Gün<input type="date" required readOnly={replacing} aria-invalid={fieldErrors.day?'true':undefined} value={day} onChange={e=>{setDay(e.target.value);clearField('day')}}/>{fieldError('day')}</label>
        <label className="check"><input type="checkbox" disabled={replacing} checked={demo} onChange={e=>setDemo(e.target.checked)}/>Sentetik deneme · kamu sıralamasına dahil değil</label>
        {replacing&&<p>Hiçbir oyuncu ilk soruyu başlatmadıysa yeni beşli hemen yayımlanır. Açılmış ama başlamamış turlar da bu soruları kullanır.</p>}
        {fieldError('version_ids')}
        {slots.map((slot,n)=><label key={n}>{n+1}. soru<select required aria-invalid={fieldErrors[`version_ids.${n}`]?'true':undefined} value={slot} onChange={e=>{setSlots(slots.map((old,i)=>i===n?e.target.value:old));clearField(`version_ids.${n}`)}}><option value="">Soru seç</option>{Array.from(choices.values()).map(v=><option key={v.id} value={v.id}>{v.label}</option>)}</select>{fieldError(`version_ids.${n}`)}</label>)}
        {!replacing&&<label>İşlem gerekçesi<input required minLength={3} maxLength={500} aria-invalid={fieldErrors.reason?'true':undefined} value={scheduleReason} onChange={e=>{setScheduleReason(e.target.value);clearField('reason')}}/>{fieldError('reason')??<span className="field-hint">Taslağı kaydetmek için en az 3, en fazla 500 karakterlik gerekçe gir.</span>}</label>}
        <button type="submit">{replacing?'Beşliyi değiştir ve yayımla':'Beşliyi kaydet'}</button>
      </fieldset>
      {editing&&<button type="button" disabled={disabled} onClick={()=>{setEditing(null);setDay('');setSlots(['','','','','']);setFieldErrors({})}}>Yeni taslağa geç</button>}
      {staleEditing&&<p role="status">Takvim güncellendi. Yeniden düzenlemek için aşağıdaki beşliyi seç.</p>}
    </form>
    <p>Taslak kaydetmek yayına açmaz. Planlanan beşli zamanı gelince otomatik açılır. Bugünün veya gelecek günün beşlisi ilk soru başlayana kadar değiştirilebilir.</p>
    {loading&&<p role="status">Takvim yükleniyor…</p>}{error&&<p role="alert">{error}</p>}
    {page?.items.map(p=><article key={p.id}><h3>{p.play_date} · {phases[p.phase]}</h3><p>{p.is_demo?'Sentetik deneme':'Resmî yayın'} · {p.scoring_version} · Sürüm {p.revision}</p>
      <ol>{p.questions.map(q=><li key={q.position}>{q.key} · {q.prompt}</li>)}</ol>
      {p.phase==='draft'&&<div className="admin-actions"><button type="button" disabled={disabled} onClick={()=>edit(p)}>Taslağı düzenle</button><button type="button" disabled={disabled} onClick={()=>openPlanDialog(p)}>Beşliyi planla</button></div>}
      {p.phase!=='draft'&&(p.can_replace?<div className="admin-actions"><button type="button" disabled={disabled} onClick={()=>edit(p)}>Beşliyi değiştir</button></div>:<p>{p.replacement_blocked_reason??'Bu beşli kilitli. Yeni soruları başka bir güne planlayabilirsin.'}</p>)}
    </article>)}
    {page?.next&&<button disabled={disabled||loading} onClick={()=>{setLoading(true);setCursor(page.next)}}>Önceki 20 yayın</button>}
    {cursor&&<button disabled={disabled||loading} onClick={()=>{setLoading(true);setCursor(null)}}>En yeni yayınlar</button>}
    <AdminActionDialog
      open={dialog!==null}
      title={dialog?.kind==='replace'?'Beşliyi değiştir ve yayımla':'Beşliyi planla'}
      description={dialog?.kind==='replace'
        ?`${dialog.publication.play_date} tarihli beşli yeni seçilen 5 soruyla hemen değiştirilecek. Açılmış ama ilk sorusu başlamamış turlar da yeni soruları kullanır.`
        :`${dialog?.publication.play_date??''} tarihli taslak beşli yayına planlanacak ve içindeki sorular sabitlenecek.`}
      details={dialog?[
        `Hedef tarih: ${dialog.publication.play_date}`,
        `Yayın türü: ${dialog.publication.is_demo?'Sentetik deneme':'Resmî yayın'} · ${phases[dialog.publication.phase]}`,
      ]:undefined}
      confirmLabel={dialog?.kind==='replace'?'Değiştir ve yayımla':'Onayla ve planla'}
      cancelLabel="Vazgeç"
      requireReason
      reason={dialogReason}
      reasonError={dialogReasonError}
      onReasonChange={value=>{setDialogReason(value);if(dialogReasonError)setDialogReasonError('')}}
      busy={disabled}
      onConfirm={confirmDialog}
      onCancel={()=>{setDialog(null);setDialogReason('');setDialogReasonError('')}}
    />
  </section>
}
