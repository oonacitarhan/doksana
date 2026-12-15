import{useCallback,useEffect,useRef,useState}from'react'
import{parseAdminCommand,parseAdminVersion,parseVersionPage}from'../../shared/admin'
import type{Action,AdminCommand,AdminVersion,Page,VersionRow}from'../../shared/admin'
import{request,ApiError}from'../api'
import FormField from'../a11y/FormField'
import LiveMessage from'../a11y/LiveMessage'
import Tabs from'../a11y/Tabs'
import VersionEditor from'./VersionEditor'
import Calendar from'./Calendar'
import Audit from'./Audit'
import OperationsPanel from'./Operations'
import DashboardPanel from'./Dashboard'
import'./admin.css'

type AdminTab='dashboard'|'questions'|'calendar'|'audit'|'operations'
const ADMIN_TABS=[
  {id:'dashboard',label:'Genel bakış'},
  {id:'questions',label:'Sorular'},
  {id:'calendar',label:'Yayın takvimi'},
  {id:'audit',label:'İşlem günlüğü'},
  {id:'operations',label:'İşletim'},
]as const

export default function Admin({initialList=null,initialTab='dashboard',initialReasonError=''}:{initialList?:Page<VersionRow>|null;initialTab?:AdminTab;initialReasonError?:string}={}){
  const[list,setList]=useState<Page<VersionRow>|null>(initialList),[cursor,setCursor]=useState<string|null>(null)
  const[current,setCurrent]=useState<AdminVersion|null>(null),[options,setOptions]=useState<VersionRow[]>(initialList?.items??[])
  const[revision,setRevision]=useState(0),[tab,setTab]=useState<AdminTab>(initialTab)
  const[busy,setBusy]=useState(false),[pending,setPending]=useState<AdminCommand|null>(null),[error,setError]=useState(''),[message,setMessage]=useState(''),[reason,setReason]=useState(''),[reasonError,setReasonError]=useState(initialReasonError)
  const[newQuestion,setNewQuestion]=useState({key:'',topic:'',pool_group:'primary',prompt:'',scope_note:''})
  const[hasChanges,setHasChanges]=useState(false),[editorMount,setEditorMount]=useState(0)
  const reasonInput=useRef<HTMLInputElement>(null)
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
  async function send(command:AdminCommand){
    setBusy(true);setError('');setMessage('')
    try{
      const {value}=await request('/api/yonetim/komut',command),result=value as{id:string;editor_revision:number}
      setPending(null);setRevision(n=>n+1);setMessage('İşlem kaydedildi.')
      if(command.action==='schedule'||command.action==='plan'||command.action==='replace')setTab('calendar')
      else{await open(result.id);setTab('questions');if(command.action==='create')setNewQuestion({key:'',topic:'',pool_group:'primary',prompt:'',scope_note:''})}
    }catch(e){
      report(e)
      if(!(e instanceof ApiError)||e.status===503)setPending(command)
      else setPending(null)
    }finally{setBusy(false)}
  }
  async function command(action:Action,payload:Record<string,unknown>){
    if(disabled)return
    if(reason.trim().length<3){
      setError('')
      setReasonError('İşlem gerekçesi en az 3 karakter olmalıdır.')
      reasonInput.current?.focus()
      return
    }
    setReasonError('')
    try{const cmd=parseAdminCommand({requestId:crypto.randomUUID(),action,payload:{...payload,reason}});setPending(cmd);await send(cmd)}
    catch(e){setError(e instanceof Error?e.message:'Alanları kontrol edin.')}
  }
  return<section className="admin" aria-labelledby="admin-title"><p className="eyebrow">YÖNETİM</p><h1 id="admin-title">Yönetim paneli.</h1>
    <p>Oyuncu ve oyun istatistiklerini izle, içerikleri ve günlük beşlileri yönet.</p>
    <LiveMessage kind="error" message={error}/><LiveMessage kind="status" message={message}/>
    {pending&&<div className="pending-command"><p>Yanıt kesinleşene kadar içerik değiştirilmez. Aynı işlem kimliğiyle yeniden denemek ikinci kayıt oluşturmaz.</p><button disabled={busy} onClick={()=>void send(pending)}>Aynı işlemi yeniden dene</button></div>}
    <button disabled={disabled||hasChanges} onClick={()=>{setError('');setRevision(n=>n+1)}}>Yönetimi yeniden yükle</button>
    {!list?<p role="status">{error?'Erişim için hesabını ve yönetici yetkini kontrol et.':'Yetki ve içerik kontrol ediliyor…'}</p>:<>
      <Tabs label="Yönetim bölümleri" tabs={ADMIN_TABS} active={tab} onChange={setTab} disabled={disabled||hasChanges}>
        {(tab==='questions'||tab==='calendar')&&<FormField label="İşlem gerekçesi" help="Kaydetme, sürüm oluşturma ve yayın için en az 3 karakterlik gerekçe gir." error={reasonError} required>
          {fieldProps=><input {...fieldProps} ref={reasonInput} required minLength={3} maxLength={500} disabled={disabled} value={reason} onChange={e=>{setReason(e.target.value);if(reasonError)setReasonError('')}}/>}
        </FormField>}
        {tab==='dashboard'?<DashboardPanel revision={revision}/>:tab==='questions'?<>
          <details className="question-picker" open={!current}><summary>Soru listesi</summary><ul className="question-list">{list.items.map(v=><li key={v.id}><button disabled={disabled||hasChanges} onClick={()=>void open(v.id)}>{v.key}<span>{v.prompt}</span></button></li>)}</ul>
            {list.next&&<button disabled={disabled} onClick={()=>setCursor(list.next)}>Sonraki 20 soru</button>}{cursor&&<button disabled={disabled} onClick={()=>setCursor(null)}>İlk sayfa</button>}
          </details>
          {current&&<>
            <button disabled={disabled} onClick={()=>void open(current.id)}>{hasChanges?'Değişiklikleri bırak ve yeniden yükle':'Kayıtlı sürümü yeniden yükle'}</button><VersionEditor key={`${current.id}:${current.editor_revision}:${editorMount}`} version={current} disabled={disabled} command={command} onDirty={setHasChanges}/></>}
          <details><summary>Yeni soru oluştur</summary><form onSubmit={e=>{e.preventDefault();void command('create',newQuestion)}}><fieldset disabled={disabled||hasChanges}><legend>Yeni taslak</legend>
            <label>Soru anahtarı<input required maxLength={80} pattern="[A-Za-z0-9_.-]+" value={newQuestion.key} onChange={e=>setNewQuestion({...newQuestion,key:e.target.value})}/></label>
            <label>Konu<input required maxLength={120} value={newQuestion.topic} onChange={e=>setNewQuestion({...newQuestion,topic:e.target.value})}/></label>
            <label>Havuz<select value={newQuestion.pool_group} onChange={e=>setNewQuestion({...newQuestion,pool_group:e.target.value})}><option value="primary">Ana havuz</option><option value="support">Destek havuzu</option><option value="prototype">Sentetik deneme</option></select></label>
            <label>Soru metni<textarea required maxLength={2000} value={newQuestion.prompt} onChange={e=>setNewQuestion({...newQuestion,prompt:e.target.value})}/></label>
            <label>Tarih / sezon ve kapsam sınırı<textarea required maxLength={4000} value={newQuestion.scope_note} onChange={e=>setNewQuestion({...newQuestion,scope_note:e.target.value})}/></label><button type="submit">Yeni soruyu kaydet</button>
          </fieldset></form></details>
        </>:tab==='calendar'?<Calendar disabled={disabled} revision={revision} options={options} command={command}/>:tab==='audit'?<Audit revision={revision}/>:<OperationsPanel revision={revision}/>}
      </Tabs>
    </>}
  </section>
}
