import{useEffect,useState}from'react'
import type{AdminVersion,Draft,Answer,Source,Action}from'../../shared/admin'
import{parseDraft}from'../../shared/admin'
import{request}from'../api'
const emptyChecks={scope:false,answers:false,aliases:false,evidence:false}
const labels={scope:'Tarih ve kapsam sınırını doğruladım',answers:'Geçerli cevap kümesinin tamamını kontrol ettim',aliases:'Türkçe/ASCII yazımları ve çakışmaları inceledim',evidence:'Her cevabın kaynak bağını doğruladım'}
const initialAnswer=():Answer=>({id:crypto.randomUUID(),kind:'futbolcu',entity_name:'',display_name:'',tier:null,rationale:null,confidence:null,side:null,spellings:[],sources:[]})
const initialSource=():Source=>({key:`K_${crypto.randomUUID().slice(0,8)}`,title:'',url:'',kind:'',checked_on:'',note:''})
export default function VersionEditor({version,disabled,command,onDirty}:{version:AdminVersion;disabled:boolean;onDirty:(dirty:boolean)=>void;command:(action:Action,payload:Record<string,unknown>)=>Promise<void>}){
  const[draft,setDraft]=useState<Draft>(()=>parseDraft(version,false)),[dirty,setDirty]=useState(false)
  const[error,setError]=useState(''),[sample,setSample]=useState(''),[preview,setPreview]=useState(''),[previewBusy,setPreviewBusy]=useState(false)
  const locked=version.status==='published'||disabled
  useEffect(()=>{
    if(!dirty)return
    const guard=(event:BeforeUnloadEvent)=>event.preventDefault()
    window.addEventListener('beforeunload',guard);return()=>window.removeEventListener('beforeunload',guard)
  },[dirty])
  function change(next:Draft){setDraft({...next,checks:{...emptyChecks}});setDirty(true);onDirty(true);setError('');setPreview('')}
  function answer(n:number,next:Answer){change({...draft,answers:draft.answers.map((a,i)=>i===n?next:a)})}
  function source(n:number,next:Source){change({...draft,sources:draft.sources.map((s,i)=>i===n?next:s)})}
  async function save(){
    try{const document=parseDraft(draft);setError('');await command('save',{id:version.id,expected:version.editor_revision,document})}
    catch(error){setError(error instanceof Error?error.message:'Kaydedilemedi.')}
  }
  async function match(){
    setPreviewBusy(true);setPreview('')
    try{const{value}=await request('/api/yonetim/eslestirme',{versionId:version.id,text:sample});
      const result=value as{normalized:string;outcome:string;matches:{answer:string;points:number|null}[]}
      setPreview(`${result.normalized} → ${result.outcome==='goal'?'Kabul':result.outcome==='ambiguous'?'Belirsiz; tam ad istenir':'Eşleşme yok'}${result.matches.map(a=>` · ${a.answer} (${a.points??'atanmadı'} puan)`).join('')}`)
    }catch(error){setPreview(error instanceof Error?error.message:'Önizleme açılamadı.')}finally{setPreviewBusy(false)}
  }
  return<section className="version-editor" aria-labelledby="version-title"><h2 id="version-title">{version.key} · Sürüm {version.revision}</h2>
    <p>{version.status==='published'?'Doğrulanmış sürüm kilitli. Değişiklik için yeni revizyon oluştur.':version.issues.length?'Taslak · İnceleme gerekiyor':'Doğrulandı · Yayına hazır taslak'} · Düzenleme {version.editor_revision}</p>
    <p>{version.topic} · {version.pool_group}</p>
    <button disabled={disabled||dirty} onClick={()=>void command('clone',{id:version.id})}>Yeni revizyon oluştur</button>
    <p>Geçmiş puan veya canlı yayın bu işlemle değişmez. Yeni revizyonun kontrol listesi yeniden tamamlanır.</p>
    <form onSubmit={event=>{event.preventDefault();void save()}}>
      <fieldset disabled={locked}><legend>Soru ve kapsam</legend>
        <label>Soru metni<textarea required maxLength={2000} value={draft.prompt} onChange={e=>change({...draft,prompt:e.target.value})}/></label>
        <label>Tarih / sezon ve kapsam sınırı<textarea required maxLength={4000} value={draft.scope_note} onChange={e=>change({...draft,scope_note:e.target.value})}/></label>
        <label>Editör notu<textarea maxLength={4000} value={draft.editor_note} onChange={e=>change({...draft,editor_note:e.target.value})}/></label>
      </fieldset>
      <fieldset disabled={locked}><legend>Kaynaklar ({draft.sources.length}/50)</legend>
        <p>Kaynağın ilgili kısmını kendin kontrol et. URL eklemek kaynak doğrulaması sayılmaz.</p>
        {draft.sources.map((s,n)=><details key={n} open={draft.sources.length<3}><summary>{s.key} · {s.title||'Yeni kaynak'}</summary>
          <label>Kaynak anahtarı<input required maxLength={80} value={s.key} onChange={e=>{const next={...s,key:e.target.value};const answers=draft.answers.map(a=>({...a,sources:a.sources.map(k=>k===s.key?next.key:k)}));change({...draft,answers,sources:draft.sources.map((old,i)=>i===n?next:old)})}}/></label>
          <label>Kaynak başlığı<input required maxLength={300} value={s.title} onChange={e=>source(n,{...s,title:e.target.value})}/></label>
          <label>Kaynak URL’si (HTTPS)<input required type="url" maxLength={2000} value={s.url} onChange={e=>source(n,{...s,url:e.target.value})}/></label>
          <label>Kaynak türü<input required maxLength={120} value={s.kind} onChange={e=>source(n,{...s,kind:e.target.value})}/></label>
          <label>Kontrol tarihi<input required type="date" value={s.checked_on} onChange={e=>source(n,{...s,checked_on:e.target.value})}/></label>
          <label>İncelenen bölüm ve olay tarihi / sezon notu<textarea maxLength={4000} value={s.note} onChange={e=>source(n,{...s,note:e.target.value})}/></label>
          <button type="button" onClick={()=>change({...draft,sources:draft.sources.filter((_,i)=>i!==n),answers:draft.answers.map(a=>({...a,sources:a.sources.filter(k=>k!==s.key)}))})}>Bu kaynağı çıkar</button>
        </details>)}
        <button type="button" disabled={draft.sources.length>=50} onClick={()=>change({...draft,sources:[...draft.sources,initialSource()]})}>Kaynak ekle</button>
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
          <fieldset><legend>Bu cevabı kanıtlayan kaynaklar</legend>{draft.sources.map((s,i)=><label key={i} className="check"><input type="checkbox" checked={a.sources.includes(s.key)} onChange={e=>answer(n,{...a,sources:e.target.checked?[...a.sources,s.key]:a.sources.filter(k=>k!==s.key)})}/>{s.key} · {s.title}</label>)}</fieldset>
          <fieldset><legend>Yazım ve alias ({a.spellings.length}/20)</legend>
            {a.spellings.map((s,i)=><div className="spelling" key={i}>
              <label>Yazım<input required maxLength={200} value={s.spelling} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,spelling:e.target.value}:old)})}/></label>
              <label>Yazım türü<select value={s.kind} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,kind:e.target.value as typeof s.kind}:old)})}><option value="canonical">Kanonik</option><option value="ascii">ASCII</option><option value="alias">Alias</option></select></label>
              <label>İnceleme<select value={s.approved?'approved':s.ambiguous?'ambiguous':'pending'} onChange={e=>answer(n,{...a,spellings:a.spellings.map((old,j)=>j===i?{...old,approved:e.target.value==='approved',ambiguous:e.target.value==='ambiguous'}:old)})}><option value="pending">Bekliyor</option><option value="approved">Kabul</option><option value="ambiguous">Belirsiz; tam ad</option></select></label>
              <button type="button" onClick={()=>answer(n,{...a,spellings:a.spellings.filter((_,j)=>i!==j)})}>Yazımı çıkar</button>
            </div>)}
            <button type="button" disabled={a.spellings.length>=20} onClick={()=>answer(n,{...a,spellings:[...a.spellings,{spelling:a.spellings.length?'':a.display_name,kind:a.spellings.length?'alias':'canonical',approved:false,ambiguous:false}]})}>Yazım ekle</button>
          </fieldset>
          <button type="button" onClick={()=>change({...draft,answers:draft.answers.filter((_,i)=>i!==n)})}>Bu cevabı çıkar</button>
        </details>)}
        <button type="button" disabled={draft.answers.length>=100} onClick={()=>change({...draft,answers:[...draft.answers,initialAnswer()]})}>Cevap ekle</button>
      </fieldset>
      <fieldset disabled={locked}><legend>İnceleme onayı</legend>
        <p>Metin, kaynak veya cevap değişince bu onaylar temizlenir. Önce düzenlemeyi bitir, ardından yeniden kontrol et.</p>
        {(Object.keys(labels)as(keyof typeof labels)[]).map(k=><label className="check" key={k}><input type="checkbox" checked={draft.checks[k]} onChange={e=>{setDraft({...draft,checks:{...draft.checks,[k]:e.target.checked}});setDirty(true);onDirty(true)}}/>{labels[k]}</label>)}
        <button type="submit">Taslağı kaydet</button>
      </fieldset>
    </form>
    {dirty&&<p role="status">Kaydedilmemiş değişiklikler var. Yayın ve eşleşme önizlemesi kayıtlı sürümü kullanır.</p>}{error&&<p role="alert">{error}</p>}
    <section aria-label="Yayın denetimi"><h3>Kayıtlı sürümün yayın denetimi</h3><ul>{version.issues.map(issue=><li key={issue}>{issue}</li>)}</ul>
      {!version.issues.length&&<p>Teknik koşullar tamam. Yayınlamak bu sürümü kilitler; geçmiş sonuçları değiştirmez.</p>}
      {version.status==='draft'&&<button disabled={disabled||dirty||version.issues.length>0} onClick={()=>void command('publish',{id:version.id,expected:version.editor_revision})}>Sürümü doğrula ve kilitle</button>}
    </section>
    <section className="match-preview"><h3>Türkçe / ASCII eşleşme önizlemesi</h3><p>Yalnız kaydedilmiş sürüm; oyunla aynı DB normalleştirmesi ve kabul/belirsiz yazım kuralları.</p>
      <label>Denenecek yazım<input maxLength={120} value={sample} onChange={e=>setSample(e.target.value)}/></label><button disabled={disabled||dirty||previewBusy||!sample.trim()} onClick={()=>void match()}>Eşleşmeyi dene</button><p role="status">{preview}</p>
    </section>
  </section>
}
