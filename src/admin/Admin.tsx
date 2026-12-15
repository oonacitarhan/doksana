import{useCallback,useEffect,useState}from'react'
import{AdminValidationError,parseAdminCommand,parseAdminVersion,parseVersionPage,toFieldErrors}from'../../shared/admin'
import type{Action,AdminCommand,AdminVersion,Page,VersionRow}from'../../shared/admin'
import{request,ApiError}from'../api'
import VersionEditor from'./VersionEditor'
import Calendar from'./Calendar'
import Audit from'./Audit'
import OperationsPanel from'./Operations'
import DashboardPanel from'./Dashboard'
import AdminActionDialog from'./AdminActionDialog'
import'./admin.css'

interface DiscardPrompt{
  title:string
  description:string
  onConfirm:()=>void
}

export default function Admin(){
  const[list,setList]=useState<Page<VersionRow>|null>(null),[cursor,setCursor]=useState<string|null>(null)
  const[current,setCurrent]=useState<AdminVersion|null>(null),[options,setOptions]=useState<VersionRow[]>([])
  const[revision,setRevision]=useState(0),[commandSuccessCount,setCommandSuccessCount]=useState(0)
  const[tab,setTab]=useState<'dashboard'|'questions'|'calendar'|'audit'|'operations'>('dashboard')
  const[busy,setBusy]=useState(false),[pending,setPending]=useState<AdminCommand|null>(null),[error,setError]=useState(''),[message,setMessage]=useState('')
  const[newQuestion,setNewQuestion]=useState({key:'',topic:'',pool_group:'primary',prompt:'',scope_note:''})
  const[createReason,setCreateReason]=useState(''),[createErrors,setCreateErrors]=useState<Record<string,string>>({})
  const[hasChanges,setHasChanges]=useState(false),[editorMount,setEditorMount]=useState(0)
  const[discardPrompt,setDiscardPrompt]=useState<DiscardPrompt|null>(null)
  const disabled=busy||pending!==null
  const report=useCallback((e:unknown)=>{
    setError(e instanceof Error?e.message:'Yönetim bağlantısı doğrulanamadı.')
    if(e instanceof ApiError&&[401,403].includes(e.status)){setList(null);setCurrent(null);setOptions([]);setHasChanges(false)}
  },[])
  useEffect(()=>{
    let active=true
    request('/api/yonetim/sorular'+(cursor?`?after=${encodeURIComponent(cursor)}`:'')).then(({value})=>parseVersionPage(value)).then(data=>{
      if(active){setList(data);setOptions(old=>Array.from(new Map([...old,...data.items].map(v=>[v.id,v])).values()))}
    }).catch((e:unknown)=>{if(active)report(e)})
    return()=>{active=false}
  },[cursor,revision,report])
  async function open(id:string){
    setBusy(true);setError('')
    try{const version=parseAdminVersion((await request(`/api/yonetim/sorular/${id}`)).value);setCurrent(version);setHasChanges(false);setEditorMount(n=>n+1);const row=parseVersionPage({items:[version],next:null}).items[0];setOptions(old=>Array.from(new Map([...old,row].map(v=>[v.id,v])).values()))}
    catch(e){report(e)}finally{setBusy(false)}
  }
  async function send(command:AdminCommand):Promise<boolean>{
    setBusy(true);setError('');setMessage('')
    try{
      const {value}=await request('/api/yonetim/komut',command),result=value as{id:string;editor_revision:number}
      setPending(null);setRevision(n=>n+1);setCommandSuccessCount(n=>n+1);setMessage('İşlem kaydedildi.')
      if(command.action==='schedule'||command.action==='plan'||command.action==='replace')setTab('calendar')
      else{
        await open(result.id);setTab('questions')
        if(command.action==='create'){setNewQuestion({key:'',topic:'',pool_group:'primary',prompt:'',scope_note:''});setCreateReason('');setCreateErrors({})}
      }
      return true
    }catch(e){
      report(e)
      if(!(e instanceof ApiError)||e.status===503)setPending(command)
      else setPending(null)
      return false
    }finally{setBusy(false)}
  }
  async function command(action:Action,payload:Record<string,unknown>):Promise<boolean>{
    if(disabled)return false
    try{
      const cmd=parseAdminCommand({requestId:crypto.randomUUID(),action,payload})
      setPending(cmd)
      return await send(cmd)
    }catch(e){
      if(e instanceof AdminValidationError)throw e
      setError(e instanceof Error?e.message:'Alanları kontrol edin.')
      return false
    }
  }
  function guardDirty(title:string,description:string,onConfirm:()=>void){
    if(!hasChanges){onConfirm();return}
    setDiscardPrompt({
      title,
      description,
      onConfirm:()=>{
        setDiscardPrompt(null)
        setHasChanges(false)
        onConfirm()
      },
    })
  }
  function clearCreateField(name:string){
    if(name in createErrors){
      const next={...createErrors}
      delete next[name]
      setCreateErrors(next)
    }
  }
  async function handleCreateSubmit(){
    const payload={...newQuestion,reason:createReason}
    try{
      parseAdminCommand({requestId:crypto.randomUUID(),action:'create',payload})
    }catch(e){
      if(e instanceof AdminValidationError){setCreateErrors(toFieldErrors(e));return}
      throw e
    }
    setCreateErrors({})
    guardDirty(
      'Yeni soruyu kaydet ve taslağı bırak',
      'Açık soruda kaydedilmemiş değişiklikler var. Yeni soruyu kaydederseniz bu değişiklikler bırakılır.',
      ()=>{void command('create',payload)},
    )
  }
  const createError=(name:string)=>createErrors[name]?<span className="field-error" role="alert">{createErrors[name]}</span>:null
  return<section className="admin" aria-labelledby="admin-title"><p className="eyebrow">YÖNETİM</p><h1 id="admin-title">Yönetim paneli.</h1>
    <p>Oyuncu ve oyun istatistiklerini izle, içerikleri ve günlük beşlileri yönet.</p>
    {error&&<p role="alert">{error}</p>}{message&&<p role="status">{message}</p>}
    {pending&&<div className="pending-command"><p>Yanıt kesinleşene kadar içerik değiştirilmez. Aynı işlem kimliğiyle yeniden denemek ikinci kayıt oluşturmaz.</p><button disabled={busy} onClick={()=>void send(pending)}>Aynı işlemi yeniden dene</button></div>}
    <button disabled={disabled} onClick={()=>guardDirty('Yönetimi yeniden yükle','Kaydedilmemiş taslak değişiklikleri var. Yönetimi yeniden yüklerseniz bu değişiklikler bırakılır.',()=>{setError('');setRevision(n=>n+1)})}>Yönetimi yeniden yükle</button>
    {!list?<p role="status">{error?'Erişim için hesabını ve yönetici yetkini kontrol et.':'Yetki ve içerik kontrol ediliyor…'}</p>:<>
      {hasChanges&&(
        <div className="unsaved-banner" role="status">
          <p>Kaydedilmemiş taslak değişiklikleri var. Başka bir sekmeye veya soruya geçerseniz bu değişiklikler bırakılır.</p>
        </div>
      )}
      <nav aria-label="Yönetim bölümleri">{(['dashboard','questions','calendar','audit','operations']as const).map((name,n)=><button key={name} disabled={disabled} aria-current={tab===name?'page':undefined} onClick={()=>{if(tab!==name)guardDirty('Kaydedilmemiş değişiklikler var','Başka bir sekmeye geçerseniz taslaktaki kaydedilmemiş değişiklikler bırakılır.',()=>setTab(name))}}>{['Genel bakış','Sorular','Yayın takvimi','İşlem günlüğü','İşletim'][n]}</button>)}</nav>
      {tab==='dashboard'?<DashboardPanel revision={revision}/>:tab==='questions'?<>
        <details className="question-picker" open={!current}><summary>Soru listesi</summary><ul className="question-list">{list.items.map(v=><li key={v.id}><button disabled={disabled} onClick={()=>guardDirty('Başka soruya geç','Taslaktaki kaydedilmemiş değişiklikler bırakılıp seçilen soru yüklenecek.',()=>{void open(v.id)})}>{v.key}<span>{v.prompt}</span></button></li>)}</ul>
          {list.next&&<button disabled={disabled} onClick={()=>setCursor(list.next)}>Sonraki 20 soru</button>}{cursor&&<button disabled={disabled} onClick={()=>setCursor(null)}>İlk sayfa</button>}
        </details>
        {current&&<>
          <button disabled={disabled} onClick={()=>guardDirty('Değişiklikleri bırak ve yeniden yükle','Bu sorudaki kaydedilmemiş değişiklikler silinip son kayıtlı sürüm yeniden yüklenecek.',()=>{void open(current.id)})}>{hasChanges?'Değişiklikleri bırak ve yeniden yükle':'Kayıtlı sürümü yeniden yükle'}</button><VersionEditor key={`${current.id}:${current.editor_revision}:${editorMount}`} version={current} disabled={disabled} command={command} onDirty={setHasChanges}/></>}
        <details><summary>Yeni soru oluştur</summary><form noValidate onSubmit={e=>{e.preventDefault();void handleCreateSubmit()}}><fieldset disabled={disabled}><legend>Yeni taslak</legend>
          <label>Soru anahtarı<input required maxLength={80} pattern="[A-Za-z0-9_.-]+" aria-invalid={createErrors.key?'true':undefined} value={newQuestion.key} onChange={e=>{setNewQuestion({...newQuestion,key:e.target.value});clearCreateField('key')}}/>{createError('key')}</label>
          <label>Konu<input required maxLength={120} aria-invalid={createErrors.topic?'true':undefined} value={newQuestion.topic} onChange={e=>{setNewQuestion({...newQuestion,topic:e.target.value});clearCreateField('topic')}}/>{createError('topic')}</label>
          <label>Havuz<select value={newQuestion.pool_group} onChange={e=>{setNewQuestion({...newQuestion,pool_group:e.target.value});clearCreateField('pool_group')}}><option value="primary">Ana havuz</option><option value="support">Destek havuzu</option><option value="prototype">Sentetik deneme</option></select>{createError('pool_group')}</label>
          <label>Soru metni<textarea required maxLength={2000} aria-invalid={createErrors.prompt?'true':undefined} value={newQuestion.prompt} onChange={e=>{setNewQuestion({...newQuestion,prompt:e.target.value});clearCreateField('prompt')}}/>{createError('prompt')}</label>
          <label>Tarih / sezon ve kapsam sınırı<textarea required maxLength={4000} aria-invalid={createErrors.scope_note?'true':undefined} value={newQuestion.scope_note} onChange={e=>{setNewQuestion({...newQuestion,scope_note:e.target.value});clearCreateField('scope_note')}}/>{createError('scope_note')}</label>
          <label>İşlem gerekçesi<input required minLength={3} maxLength={500} aria-invalid={createErrors.reason?'true':undefined} value={createReason} onChange={e=>{setCreateReason(e.target.value);clearCreateField('reason')}}/>{createError('reason')??<span className="field-hint">Yeni soru oluşturmak için en az 3, en fazla 500 karakterlik gerekçe gir.</span>}</label>
          <button type="submit">Yeni soruyu kaydet</button>
        </fieldset></form></details>
      </>:tab==='calendar'?<Calendar disabled={disabled} revision={revision} commandSuccessCount={commandSuccessCount} options={options} command={command}/>:tab==='audit'?<Audit revision={revision}/>:<OperationsPanel revision={revision}/>}
    </>}
    <AdminActionDialog
      open={discardPrompt!==null}
      title={discardPrompt?.title??''}
      description={discardPrompt?.description??''}
      confirmLabel="Değişiklikleri bırak"
      cancelLabel="Düzenlemeye dön"
      busy={busy}
      onConfirm={()=>{discardPrompt?.onConfirm()}}
      onCancel={()=>setDiscardPrompt(null)}
    />
  </section>
}
