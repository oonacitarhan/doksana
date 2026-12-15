import{useEffect,useState}from'react'
import type{AdminVersion,Draft,Answer,Action}from'../../shared/admin'
import{parseDraft}from'../../shared/admin'
import{request}from'../api'
const initialAnswer=():Answer=>({id:crypto.randomUUID(),kind:'futbolcu',entity_name:'',display_name:'',tier:null,rationale:null,confidence:null,side:null,spellings:[],sources:[],short_forms:null})
export default function VersionEditor({version,disabled,command,onDirty}:{version:AdminVersion;disabled:boolean;onDirty:(dirty:boolean)=>void;command:(action:Action,payload:Record<string,unknown>)=>Promise<void>}){
  const[draft,setDraft]=useState<Draft>(()=>parseDraft(version,false)),[dirty,setDirty]=useState(false)
  const[error,setError]=useState(''),[sample,setSample]=useState(''),[preview,setPreview]=useState(''),[previewBusy,setPreviewBusy]=useState(false)
  const locked=version.status==='published'||disabled
  useEffect(()=>{
    if(!dirty)return
    const guard=(event:BeforeUnloadEvent)=>event.preventDefault()
    window.addEventListener('beforeunload',guard);return()=>window.removeEventListener('beforeunload',guard)
  },[dirty])
  function change(next:Draft){setDraft(next);setDirty(true);onDirty(true);setError('');setPreview('')}
  function answer(n:number,next:Answer){change({...draft,answers:draft.answers.map((a,i)=>i===n?next:a)})}
  async function save(){
    try{const document=parseDraft(draft);setError('');await command('save',{id:version.id,expected:version.editor_revision,document})}
    catch(error){setError(error instanceof Error?error.message:'Kaydedilemedi.')}
  }
  async function match(){
    setPreviewBusy(true);setPreview('')
    try{const{value}=await request('/api/yonetim/eslestirme',{versionId:version.id,text:sample});
      const result=value as{normalized:string;outcome:string;matches:{answer:string;points:number|null;selected:boolean;match_kind:string;distance:number}[]}
      const kinds:Record<string,string>={exact:'Tam cevap',alias:'Tanımlı yazım',short:'Kısa ad',fuzzy:'Yakın yazım'}
      setPreview(`${result.normalized} → ${result.outcome==='goal'?'Kabul':'Eşleşme yok'}${result.matches.map(a=>` · ${a.selected?'Seçilen: ':''}${a.answer} (${a.points??'atanmadı'} puan · ${kinds[a.match_kind]}${a.distance?` · ${a.distance} hata`:''})`).join('')}`)
    }catch(error){setPreview(error instanceof Error?error.message:'Önizleme açılamadı.')}finally{setPreviewBusy(false)}
  }
  return<section className="version-editor" aria-labelledby="version-title"><h2 id="version-title">{version.key}</h2>
    <p>{version.status==='published'?'Günlük yayında kullanılan soru sabitlenmiştir.':version.issues.length?'Eksik alan var':'Yayına hazır'} · Düzenleme {version.editor_revision}</p>
    <p>{version.topic} · {version.pool_group}</p>
    <form onSubmit={event=>{event.preventDefault();void save()}}>
      <fieldset disabled={locked}><legend>Soru ve kapsam</legend>
        <label>Soru metni<textarea required maxLength={2000} value={draft.prompt} onChange={e=>change({...draft,prompt:e.target.value})}/></label>
        <label>Tarih / sezon ve kapsam sınırı<textarea required maxLength={4000} value={draft.scope_note} onChange={e=>change({...draft,scope_note:e.target.value})}/></label>
        <label>Editör notu<textarea maxLength={4000} value={draft.editor_note} onChange={e=>change({...draft,editor_note:e.target.value})}/></label>
      </fieldset>
      <fieldset disabled={locked}><legend>Cevaplar ({draft.answers.length}/100)</legend>
        <p>Boş puan ölçülmüş veri değildir. Her soruda en az bir 100 puanlık cevap gerekir.</p>
        {draft.answers.map((a,n)=><details key={a.id} open={draft.answers.length<3}><summary>{a.display_name||'Yeni cevap'} · {a.tier===null?'Puan atanmadı':`${a.tier*20} puan`}</summary>
          <label>Varlık türü<select value={a.kind} onChange={e=>answer(n,{...a,kind:e.target.value as Answer['kind']})}>{['futbolcu','kulüp','millî takım','turnuva yılı'].map(v=><option key={v}>{v}</option>)}</select></label>
          <label>Kanonik varlık adı<input required maxLength={200} value={a.entity_name} onChange={e=>answer(n,{...a,entity_name:e.target.value})}/></label>
          <label>Cevabın görünen adı<input required maxLength={200} value={a.display_name} onChange={e=>answer(n,{...a,display_name:e.target.value})}/></label>
          <label>Puan kademesi<select value={a.tier??''} onChange={e=>answer(n,{...a,tier:e.target.value?Number(e.target.value):null})}><option value="">Atanmadı</option>{[1,2,3,4,5].map(v=><option key={v} value={v}>{v*20} puan</option>)}</select></label>
          <label>Nadirlik gerekçesi<textarea maxLength={2000} value={a.rationale??''} onChange={e=>answer(n,{...a,rationale:e.target.value||null})}/></label>
          <label>Gerekçeye güven<select value={a.confidence??''} onChange={e=>answer(n,{...a,confidence:e.target.value?e.target.value as Answer['confidence']:null})}><option value="">Atanmadı</option><option value="low">Düşük</option><option value="medium">Orta</option><option value="high">Yüksek</option></select></label>
          <label>Sabit kale yönü<select value={a.side??''} onChange={e=>answer(n,{...a,side:e.target.value?e.target.value as Answer['side']:null})}><option value="">Atanmadı</option><option value="left">Sol</option><option value="right">Sağ</option></select></label>
          <label className="check"><input type="checkbox" checked={a.short_forms==null} onChange={e=>answer(n,{...a,short_forms:e.target.checked?null:[]})}/>Kısa adları otomatik üret</label>
          {a.short_forms==null?<p>Ad/soyad ve kulüp adındaki anlamlı kelimeler kabul edilir. Spor, sportif, faaliyetler gibi genel kelimeler tek başına kabul edilmez.</p>:<label>Elle kabul edilen kısa adlar<textarea maxLength={2419} value={a.short_forms.join('\n')} onChange={e=>answer(n,{...a,short_forms:e.target.value.split('\n')})}/><span>Her satıra bir ad, en fazla 20 ad. Boş bırakmak otomatik kısa adları kapatır. Tam cevap ve ayrıca tanımladığın alias yazımları korunur.</span></label>}
          <fieldset><legend>Yazım ve alias ({a.spellings.length}/20)</legend>
            {a.spellings.map((s,i)=><div className="spelling" key={i}>
              <label>Yazım<input required maxLength={200} value={s.spelling} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,spelling:e.target.value}:old)})}/></label>
              <label>Yazım türü<select value={s.kind} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,kind:e.target.value as typeof s.kind}:old)})}><option value="canonical">Kanonik</option><option value="ascii">ASCII</option><option value="alias">Alias</option></select></label>
              <button className="btn-danger" type="button" onClick={()=>answer(n,{...a,spellings:a.spellings.filter((_,j)=>i!==j)})}>Yazımı çıkar</button>
            </div>)}
            <button className="btn-secondary" type="button" disabled={a.spellings.length>=20} onClick={()=>answer(n,{...a,spellings:[...a.spellings,{spelling:a.spellings.length?'':a.display_name,kind:a.spellings.length?'alias':'canonical',approved:false,ambiguous:false}]})}>Yazım ekle</button>
          </fieldset>
          <button className="btn-danger" type="button" onClick={()=>change({...draft,answers:draft.answers.filter((_,i)=>i!==n)})}>Bu cevabı çıkar</button>
        </details>)}
        <button className="btn-secondary" type="button" disabled={draft.answers.length>=100} onClick={()=>change({...draft,answers:[...draft.answers,initialAnswer()]})}>Cevap ekle</button>
      </fieldset>
      <fieldset disabled={locked}><legend>Kaydet</legend>
        <button className="btn-primary" type="submit">Soruyu kaydet</button>
      </fieldset>
    </form>
    {dirty&&<p role="status">Kaydedilmemiş değişiklikler var. Yayın ve eşleşme önizlemesi kayıtlı sürümü kullanır.</p>}{error&&<p role="alert">{error}</p>}
    <section aria-label="Yayın denetimi"><h3>Kayıtlı sorunun durumu</h3><ul>{version.issues.map(issue=><li key={issue}>{issue}</li>)}</ul>
      {!version.issues.length&&<p>Yayına hazır. Günlük beşliyi planladığında soru sabitlenir.</p>}

    </section>
    <section className="match-preview"><h3>Cevap eşleşme önizlemesi</h3><p>Kayıtlı sürüm ve oyun aynı kuralları kullanır. Tam cevap önceliklidir; aynı eşleşme düzeyinde en yüksek puan seçilir. Yakın yazımda 4–7 harf için 1, 8 ve üzeri için 2 hata kabul edilir. Üç harf ve altında yazım doğru olmalıdır.</p>
      <label>Denenecek yazım<input maxLength={120} value={sample} onChange={e=>setSample(e.target.value)}/></label><button className="btn-secondary" disabled={disabled||dirty||previewBusy||!sample.trim()} aria-busy={previewBusy||undefined} onClick={()=>void match()}>Eşleşmeyi dene</button><p role="status">{preview}</p>
    </section>
  </section>
}
