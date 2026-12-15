import{useEffect,useState}from'react'
import type{FormEvent}from'react'
import{parseProfile}from'../shared/leaderboard'
import{request}from'./api'

type Feedback = { kind: 'idle' } | { kind: 'load_error' | 'save_error' | 'save_success'; text: string }

export default function Profile(){
  const[name,setName]=useState(''),[saved,setSaved]=useState<string|null>(null)
  const[busy,setBusy]=useState(true),[feedback,setFeedback]=useState<Feedback>({kind:'idle'}),[revision,setRevision]=useState(0)
  useEffect(()=>{
    let active=true
    request('/api/profil').then(({value})=>parseProfile(value)).then(profile=>{if(active){setName(profile.nickname??'');setSaved(profile.nickname);setFeedback({kind:'idle'})}})
      .catch((error:unknown)=>{if(active)setFeedback({kind:'load_error',text:error instanceof Error?error.message:'Profil yüklenemedi.'})}).finally(()=>{if(active)setBusy(false)})
    return()=>{active=false}
  },[revision])
  async function save(event:FormEvent){
    event.preventDefault();if(busy)return
    setBusy(true);setFeedback({kind:'idle'})
    try{const profile=parseProfile((await request('/api/profil/takma-ad',{nickname:name})).value);setName(profile.nickname??'');setSaved(profile.nickname);setFeedback({kind:'save_success',text:'Takma adın kaydedildi.'})}
    catch(error){setFeedback({kind:'save_error',text:error instanceof Error?error.message:'Kaydedilemedi.'})}
    finally{setBusy(false)}
  }
  return<section className="profile" aria-labelledby="nickname-title"><h2 id="nickname-title">Sahadaki adın</h2>
    <p>Bu takma ad kamu sıralamasında herkese açık olacak. E-posta adresin paylaşılmaz.</p>
    <form onSubmit={event=>void save(event)}><label htmlFor="nickname">Takma adın</label>
      <input id="nickname" name="nickname" value={name} onChange={event=>setName(event.target.value)} minLength={3} maxLength={24} required disabled={busy} autoComplete="off" aria-describedby="nickname-rule"/>
      <p id="nickname-rule">3–24 karakter; Türkçe harf, rakam ve alt çizgi. Çağrı ile Cagri aynı ad sayılır. Sonradan değiştirebilirsin.</p>
      <button type="submit" disabled={busy||name===saved}>{busy?'Bekle…':'Takma adı kaydet'}</button></form>
    {feedback.kind!=='idle'&&<p className={feedback.kind==='save_success'?'profile-success':undefined} role={feedback.kind==='save_success'?'status':'alert'}>{feedback.text}</p>}
    {feedback.kind==='load_error'&&!busy&&<button type="button" className="text-button" onClick={()=>{setBusy(true);setFeedback({kind:'idle'});setRevision(n=>n+1)}}>Profili yeniden yükle</button>}
  </section>
}
