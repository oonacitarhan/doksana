import{useEffect,useState}from'react'
import type{AdminVersion,Draft,Answer,Action,Spelling}from'../../shared/admin'
import{AdminValidationError,parseAdminCommand,parseDraft,toFieldErrors}from'../../shared/admin'
import{request}from'../api'

const initialAnswer=():Answer=>({id:crypto.randomUUID(),kind:'futbolcu',entity_name:'',display_name:'',tier:null,rationale:null,confidence:null,side:null,spellings:[],sources:[],short_forms:null})

type UndoItem=
  |{kind:'answer';index:number;answer:Answer}
  |{kind:'spelling';answerId:string;answerLabel:string;index:number;spelling:Spelling}

export default function VersionEditor({version,disabled,command,onDirty}:{version:AdminVersion;disabled:boolean;onDirty:(dirty:boolean)=>void;command:(action:Action,payload:Record<string,unknown>)=>Promise<boolean|void>}){
  const[draft,setDraft]=useState<Draft>(()=>parseDraft(version,false)),[dirty,setDirty]=useState(false)
  const[reason,setReason]=useState(''),[fieldErrors,setFieldErrors]=useState<Record<string,string>>({})
  const[undo,setUndo]=useState<UndoItem|null>(null)
  const[error,setError]=useState(''),[sample,setSample]=useState(''),[preview,setPreview]=useState(''),[previewBusy,setPreviewBusy]=useState(false)
  const locked=version.status==='published'||disabled
  useEffect(()=>{
    if(!dirty)return
    const guard=(event:BeforeUnloadEvent)=>event.preventDefault()
    window.addEventListener('beforeunload',guard);return()=>window.removeEventListener('beforeunload',guard)
  },[dirty])
  function clearField(field:string){
    if(field in fieldErrors){
      const next={...fieldErrors}
      delete next[field]
      setFieldErrors(next)
    }
  }
  function change(next:Draft,clearedField?:string){
    setDraft(next);setDirty(true);onDirty(true);setError('');setPreview('')
    if(clearedField)clearField(clearedField)
  }
  function answer(n:number,next:Answer,clearedField?:string){
    change({...draft,answers:draft.answers.map((a,i)=>i===n?next:a)},clearedField)
  }
  function removeSpelling(answerIndex:number,spellingIndex:number){
    const currentAnswer=draft.answers[answerIndex]
    const removed=currentAnswer.spellings[spellingIndex]
    if(!removed)return
    setUndo({kind:'spelling',answerId:currentAnswer.id,answerLabel:currentAnswer.display_name||'Yeni cevap',index:spellingIndex,spelling:removed})
    answer(answerIndex,{...currentAnswer,spellings:currentAnswer.spellings.filter((_,j)=>j!==spellingIndex)})
  }
  function removeAnswer(answerIndex:number){
    const removed=draft.answers[answerIndex]
    if(!removed)return
    setUndo({kind:'answer',index:answerIndex,answer:removed})
    change({...draft,answers:draft.answers.filter((_,i)=>i!==answerIndex)})
  }
  function restoreUndo(){
    if(!undo)return
    if(undo.kind==='answer'){
      const answers=[...draft.answers]
      answers.splice(Math.min(undo.index,answers.length),0,undo.answer)
      change({...draft,answers})
    }else{
      const targetIndex=draft.answers.findIndex(a=>a.id===undo.answerId)
      if(targetIndex>=0){
        const target=draft.answers[targetIndex]
        const spellings=[...target.spellings]
        spellings.splice(Math.min(undo.index,spellings.length),0,undo.spelling)
        answer(targetIndex,{...target,spellings})
      }
    }
    setUndo(null)
  }
  async function save(){
    try{
      const parsed=parseAdminCommand({requestId:crypto.randomUUID(),action:'save',payload:{id:version.id,expected:version.editor_revision,document:draft,reason}})
      setFieldErrors({});setError('')
      const ok=await command('save',{id:version.id,expected:version.editor_revision,document:parsed.payload.document,reason})
      if(ok===true){setReason('');setUndo(null)}
    }catch(err){
      if(err instanceof AdminValidationError){
        const map=toFieldErrors(err)
        setFieldErrors(map)
        setError(map._form??'')
      }else{
        setError(err instanceof Error?err.message:'Kaydedilemedi.')
      }
    }
  }
  async function match(){
    setPreviewBusy(true);setPreview('')
    try{const{value}=await request('/api/yonetim/eslestirme',{versionId:version.id,text:sample});
      const result=value as{normalized:string;outcome:string;matches:{answer:string;points:number|null;selected:boolean;match_kind:string;distance:number}[]}
      const kinds:Record<string,string>={exact:'Tam cevap',alias:'Tanımlı yazım',short:'Kısa ad',fuzzy:'Yakın yazım'}
      setPreview(`${result.normalized} → ${result.outcome==='goal'?'Kabul':'Eşleşme yok'}${result.matches.map(a=>` · ${a.selected?'Seçilen: ':''}${a.answer} (${a.points??'atanmadı'} puan · ${kinds[a.match_kind]}${a.distance?` · ${a.distance} hata`:''})`).join('')}`)
    }catch(err){setPreview(err instanceof Error?err.message:'Önizleme açılamadı.')}finally{setPreviewBusy(false)}
  }
  const fieldError=(name:string)=>fieldErrors[name]?<span className="field-error" role="alert">{fieldErrors[name]}</span>:null
  return<section className="version-editor" aria-labelledby="version-title"><h2 id="version-title">{version.key}</h2>
    <p>{version.status==='published'?'Günlük yayında kullanılan soru sabitlenmiştir.':version.issues.length?'Eksik alan var':'Yayına hazır'} · Düzenleme {version.editor_revision}</p>
    <p>{version.topic} · {version.pool_group}</p>
    {undo&&(
      <div className="undo-banner" role="status" aria-live="polite">
        <p>{undo.kind==='answer'?`"${undo.answer.display_name||'Yeni cevap'}" cevabı taslaktan çıkarıldı.`:`"${undo.spelling.spelling||'Boş yazım'}" yazımı (${undo.answerLabel}) çıkarıldı.`}</p>
        <button type="button" disabled={locked} onClick={restoreUndo}>Geri al</button>
      </div>
    )}
    <form noValidate onSubmit={event=>{event.preventDefault();void save()}}>
      <fieldset disabled={locked}><legend>Soru ve kapsam</legend>
        <label>Soru metni<textarea required maxLength={2000} aria-invalid={fieldErrors.prompt?'true':undefined} value={draft.prompt} onChange={e=>change({...draft,prompt:e.target.value},'prompt')}/>{fieldError('prompt')}</label>
        <label>Tarih / sezon ve kapsam sınırı<textarea required maxLength={4000} aria-invalid={fieldErrors.scope_note?'true':undefined} value={draft.scope_note} onChange={e=>change({...draft,scope_note:e.target.value},'scope_note')}/>{fieldError('scope_note')}</label>
        <label>Editör notu<textarea maxLength={4000} aria-invalid={fieldErrors.editor_note?'true':undefined} value={draft.editor_note} onChange={e=>change({...draft,editor_note:e.target.value},'editor_note')}/>{fieldError('editor_note')}</label>
      </fieldset>
      <fieldset disabled={locked}><legend>Cevaplar ({draft.answers.length}/100)</legend>
        <p>Boş puan ölçülmüş veri değildir. Her soruda en az bir 100 puanlık cevap gerekir.</p>
        {fieldError('answers')}
        {draft.answers.map((a,n)=>{
          const answerPrefix=`answers.${n}.`
          const hasAnswerError=Object.keys(fieldErrors).some(k=>k.startsWith(answerPrefix))
          return<details key={a.id} open={draft.answers.length<3||hasAnswerError}><summary>{a.display_name||'Yeni cevap'} · {a.tier===null?'Puan atanmadı':`${a.tier*20} puan`}{hasAnswerError?' · Hatalı alan var':''}</summary>
            <label>Varlık türü<select value={a.kind} onChange={e=>answer(n,{...a,kind:e.target.value as Answer['kind']},`answers.${n}.kind`)}>{['futbolcu','kulüp','millî takım','turnuva yılı'].map(v=><option key={v}>{v}</option>)}</select></label>
            <label>Kanonik varlık adı<input required maxLength={200} aria-invalid={fieldErrors[`answers.${n}.entity_name`]?'true':undefined} value={a.entity_name} onChange={e=>answer(n,{...a,entity_name:e.target.value},`answers.${n}.entity_name`)}/>{fieldError(`answers.${n}.entity_name`)}</label>
            <label>Cevabın görünen adı<input required maxLength={200} aria-invalid={fieldErrors[`answers.${n}.display_name`]?'true':undefined} value={a.display_name} onChange={e=>answer(n,{...a,display_name:e.target.value},`answers.${n}.display_name`)}/>{fieldError(`answers.${n}.display_name`)}</label>
            <label>Puan kademesi<select value={a.tier??''} onChange={e=>answer(n,{...a,tier:e.target.value?Number(e.target.value):null},`answers.${n}.tier`)}><option value="">Atanmadı</option>{[1,2,3,4,5].map(v=><option key={v} value={v}>{v*20} puan</option>)}</select>{fieldError(`answers.${n}.tier`)}</label>
            <label>Nadirlik gerekçesi<textarea maxLength={2000} aria-invalid={fieldErrors[`answers.${n}.rationale`]?'true':undefined} value={a.rationale??''} onChange={e=>answer(n,{...a,rationale:e.target.value||null},`answers.${n}.rationale`)}/>{fieldError(`answers.${n}.rationale`)}</label>
            <label>Gerekçeye güven<select value={a.confidence??''} onChange={e=>answer(n,{...a,confidence:e.target.value?e.target.value as Answer['confidence']:null})}><option value="">Atanmadı</option><option value="low">Düşük</option><option value="medium">Orta</option><option value="high">Yüksek</option></select></label>
            <label>Sabit kale yönü<select value={a.side??''} onChange={e=>answer(n,{...a,side:e.target.value?e.target.value as Answer['side']:null})}><option value="">Atanmadı</option><option value="left">Sol</option><option value="right">Sağ</option></select></label>
            <label className="check"><input type="checkbox" checked={a.short_forms==null} onChange={e=>answer(n,{...a,short_forms:e.target.checked?null:[]},`answers.${n}.short_forms`)}/>Kısa adları otomatik üret</label>
            {a.short_forms==null?<p>Ad/soyad ve kulüp adındaki anlamlı kelimeler kabul edilir. Spor, sportif, faaliyetler gibi genel kelimeler tek başına kabul edilmez.</p>:<label>Elle kabul edilen kısa adlar<textarea maxLength={2419} aria-invalid={fieldErrors[`answers.${n}.short_forms`]?'true':undefined} value={a.short_forms.join('\n')} onChange={e=>answer(n,{...a,short_forms:e.target.value.split('\n')},`answers.${n}.short_forms`)}/><span>Her satıra bir ad, en fazla 20 ad. Boş bırakmak otomatik kısa adları kapatır. Tam cevap ve ayrıca tanımladığın alias yazımları korunur.</span>{fieldError(`answers.${n}.short_forms`)}</label>}
            <fieldset><legend>Yazım ve alias ({a.spellings.length}/20)</legend>
              {fieldError(`answers.${n}.spellings`)}
              {a.spellings.map((s,i)=><div className="spelling" key={i}>
                <label>Yazım<input required maxLength={200} aria-invalid={fieldErrors[`answers.${n}.spellings.${i}.spelling`]?'true':undefined} value={s.spelling} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,spelling:e.target.value}:old)},`answers.${n}.spellings.${i}.spelling`)}/>{fieldError(`answers.${n}.spellings.${i}.spelling`)}</label>
                <label>Yazım türü<select value={s.kind} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,kind:e.target.value as typeof s.kind}:old)})}><option value="canonical">Kanonik</option><option value="ascii">ASCII</option><option value="alias">Alias</option></select></label>
                <button type="button" onClick={()=>removeSpelling(n,i)}>Yazımı çıkar</button>
                {fieldError(`answers.${n}.spellings.${i}`)}
              </div>)}
              <button type="button" disabled={a.spellings.length>=20} onClick={()=>answer(n,{...a,spellings:[...a.spellings,{spelling:a.spellings.length?'':a.display_name,kind:a.spellings.length?'alias':'canonical',approved:false,ambiguous:false}]})}>Yazım ekle</button>
            </fieldset>
            <button type="button" onClick={()=>removeAnswer(n)}>Bu cevabı çıkar</button>
          </details>
        })}
        <button type="button" disabled={draft.answers.length>=100} onClick={()=>change({...draft,answers:[...draft.answers,initialAnswer()]})}>Cevap ekle</button>
      </fieldset>
      <fieldset disabled={locked}><legend>Kaydet</legend>
        <label>İşlem gerekçesi<input required minLength={3} maxLength={500} aria-invalid={fieldErrors.reason?'true':undefined} value={reason} onChange={e=>{setReason(e.target.value);clearField('reason')}}/>{fieldError('reason')??<span className="field-hint">Kaydetmek için en az 3, en fazla 500 karakterlik gerekçe gir.</span>}</label>
        <button type="submit">Soruyu kaydet</button>
      </fieldset>
    </form>
    {dirty&&<p role="status">Kaydedilmemiş değişiklikler var. Yayın ve eşleşme önizlemesi kayıtlı sürümü kullanır.</p>}{error&&<p role="alert">{error}</p>}
    <section aria-label="Yayın denetimi"><h3>Kayıtlı sorunun durumu</h3><ul>{version.issues.map(issue=><li key={issue}>{issue}</li>)}</ul>
      {!version.issues.length&&<p>Yayına hazır. Günlük beşliyi planladığında soru sabitlenir.</p>}
    </section>
    <section className="match-preview"><h3>Cevap eşleşme önizlemesi</h3><p>Kayıtlı sürüm ve oyun aynı kuralları kullanır. Tam cevap önceliklidir; aynı eşleşme düzeyinde en yüksek puan seçilir. Yakın yazımda 4–7 harf için 1, 8 ve üzeri için 2 hata kabul edilir. Üç harf ve altında yazım doğru olmalıdır.</p>
      <label>Denenecek yazım<input maxLength={120} value={sample} onChange={e=>setSample(e.target.value)}/></label><button disabled={disabled||dirty||previewBusy||!sample.trim()} onClick={()=>void match()}>Eşleşmeyi dene</button><p role="status">{preview}</p>
    </section>
  </section>
}
