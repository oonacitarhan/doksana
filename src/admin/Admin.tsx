import{useCallback,useEffect,useState}from'react'
import{parseAdminCommand,parseAdminVersion,parseVersionPage}from'../../shared/admin'
import type{Action,AdminCommand,AdminVersion,Page,VersionRow}from'../../shared/admin'
import{request,ApiError}from'../api'
import VersionEditor from'./VersionEditor'
import Calendar from'./Calendar'
import Audit from'./Audit'
import OperationsPanel from'./Operations'
import'./admin.css'
export default function Admin(){
  const[list,setList]=useState<Page<VersionRow>|null>(null),[cursor,setCursor]=useState<string|null>(null)
  const[current,setCurrent]=useState<AdminVersion|null>(null),[options,setOptions]=useState<VersionRow[]>([])
  const[revision,setRevision]=useState(0),[tab,setTab]=useState<'questions'|'calendar'|'audit'|'operations'>('questions')
  const[busy,setBusy]=useState(false),[pending,setPending]=useState<AdminCommand|null>(null),[error,setError]=useState(''),[message,setMessage]=useState(''),[reason,setReason]=useState('')
  const[newQuestion,setNewQuestion]=useState({key:'',topic:'',pool_group:'primary',prompt:'',scope_note:''})
  const[hasChanges,setHasChanges]=useState(false),[editorMount,setEditorMount]=useState(0)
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
      if(command.action==='schedule'||command.action==='plan')setTab('calendar')
      else{await open(result.id);setTab('questions');if(command.action==='create')setNewQuestion({key:'',topic:'',pool_group:'primary',prompt:'',scope_note:''})}
    }catch(e){
      report(e)
      if(!(e instanceof ApiError)||e.status===503)setPending(command)
      else setPending(null)
    }finally{setBusy(false)}
  }
  async function command(action:Action,payload:Record<string,unknown>){
    if(disabled)return
    try{const cmd=parseAdminCommand({requestId:crypto.randomUUID(),action,payload:{...payload,reason}});setPending(cmd);await send(cmd)}
    catch(e){setError(e instanceof Error?e.message:'Alanları kontrol edin.')}
  }
  return<section className="admin" aria-labelledby="admin-title"><p className="eyebrow">İÇERİK YÖNETİMİ</p><h1 id="admin-title">Editör masası.</h1>
    <p>Yalnız yetkilendirilmiş Google hesapları. İçerik, kaynak ve puan doğruluğu editör incelemesi gerektirir.</p>
    {error&&<p role="alert">{error}</p>}{message&&<p role="status">{message}</p>}
    {pending&&<div className="pending-command"><p>Yanıt kesinleşene kadar içerik değiştirilmez. Aynı işlem kimliğiyle yeniden denemek ikinci kayıt oluşturmaz.</p><button disabled={busy} onClick={()=>void send(pending)}>Aynı işlemi yeniden dene</button></div>}
    <button disabled={disabled||hasChanges} onClick={()=>{setError('');setRevision(n=>n+1)}}>Yönetimi yeniden yükle</button>
    {!list?<p role="status">{error?'Erişim için hesabını ve yönetici yetkini kontrol et.':'Yetki ve içerik kontrol ediliyor…'}</p>:<>
      <nav aria-label="Yönetim bölümleri">{(['questions','calendar','audit','operations']as const).map((name,n)=><button key={name} disabled={disabled||hasChanges} aria-current={tab===name?'page':undefined} onClick={()=>setTab(name)}>{['Sorular','Yayın takvimi','İşlem günlüğü','İşletim'][n]}</button>)}</nav>
      {tab!=='operations'&&<><label>İşlem gerekçesi<input required minLength={3} maxLength={500} disabled={disabled} value={reason} onChange={e=>setReason(e.target.value)}/></label><p>Kaydetme, sürüm oluşturma ve yayın için en az 3 karakterlik gerekçe gir.</p></>}
      {tab==='questions'?<>
        <details className="question-picker" open={!current}><summary>Soru listesi</summary><ul className="question-list">{list.items.map(v=><li key={v.id}><button disabled={disabled||hasChanges} onClick={()=>void open(v.id)}>{v.key} · Sürüm {v.revision} · {v.status==='published'?'Kilitli':'Taslak'}<span>{v.prompt}</span></button></li>)}</ul>
          {list.next&&<button disabled={disabled} onClick={()=>setCursor(list.next)}>Sonraki 20 soru</button>}{cursor&&<button disabled={disabled} onClick={()=>setCursor(null)}>İlk sayfa</button>}
        </details>
        {current&&<><label>Soru geçmişi<select disabled={disabled||hasChanges} value={current.id} onChange={e=>void open(e.target.value)}>{current.versions.map(v=><option key={v.id} value={v.id}>Sürüm {v.revision} · {v.status==='published'?'Kilitli':'Taslak'}</option>)}</select></label>
          <button disabled={disabled} onClick={()=>void open(current.id)}>{hasChanges?'Değişiklikleri bırak ve yeniden yükle':'Kayıtlı sürümü yeniden yükle'}</button><VersionEditor key={`${current.id}:${current.editor_revision}:${editorMount}`} version={current} disabled={disabled} command={command} onDirty={setHasChanges}/></>}
        <details><summary>Yeni soru oluştur</summary><form onSubmit={e=>{e.preventDefault();void command('create',newQuestion)}}><fieldset disabled={disabled||hasChanges}><legend>Yeni taslak</legend>
          <label>Soru anahtarı<input required maxLength={80} pattern="[A-Za-z0-9_.-]+" value={newQuestion.key} onChange={e=>setNewQuestion({...newQuestion,key:e.target.value})}/></label>
          <label>Konu<input required maxLength={120} value={newQuestion.topic} onChange={e=>setNewQuestion({...newQuestion,topic:e.target.value})}/></label>
          <label>Havuz<select value={newQuestion.pool_group} onChange={e=>setNewQuestion({...newQuestion,pool_group:e.target.value})}><option value="primary">Ana havuz</option><option value="support">Destek havuzu</option><option value="prototype">Sentetik deneme</option></select></label>
          <label>Soru metni<textarea required maxLength={2000} value={newQuestion.prompt} onChange={e=>setNewQuestion({...newQuestion,prompt:e.target.value})}/></label>
          <label>Tarih / sezon ve kapsam sınırı<textarea required maxLength={4000} value={newQuestion.scope_note} onChange={e=>setNewQuestion({...newQuestion,scope_note:e.target.value})}/></label><button type="submit">Yeni soruyu kaydet</button>
        </fieldset></form></details>
      </>:tab==='calendar'?<Calendar disabled={disabled} revision={revision} options={options} command={command}/>:tab==='audit'?<Audit revision={revision}/>:<OperationsPanel revision={revision}/>}
    </>}
  </section>
}
