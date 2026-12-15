import{useEffect,useState}from'react'
import{parseAudit}from'../../shared/admin'
import type{AuditRow,Page}from'../../shared/admin'
import{request}from'../api'
const names:Record<string,string>={role_grant:'Yönetici yetkisi verildi',role_revoke:'Yönetici yetkisi kaldırıldı',create:'Soru oluşturuldu',clone:'Yeni revizyon',save:'Taslak düzenlendi',publish:'Sürüm kilitlendi',schedule:'Günlük taslak',plan:'Beşli planlandı',replace:'Başlamamış beşli değiştirildi',auto_schedule:'Günlük beşli otomatik seçildi'}
export default function Audit({revision}:{revision:number}){
  const[page,setPage]=useState<Page<AuditRow>|null>(null),[cursor,setCursor]=useState<string|null>(null),[error,setError]=useState('')
  useEffect(()=>{let active=true;request('/api/yonetim/gunluk'+(cursor?`?before=${cursor}`:'')).then(({value})=>parseAudit(value)).then(p=>{if(active){setPage(p);setError('')}}).catch((e:unknown)=>{if(active)setError(e instanceof Error?e.message:'Günlük yüklenemedi.')});return()=>{active=false}},[revision,cursor])
  return<section><h2>İşlem günlüğü</h2><p>Yetki, düzenleme ve yayın işlemlerinin gerekçesiyle eski/yeni değerleri. Ham oyun gönderimleri ve oturum anahtarları burada tutulmaz.</p>{error&&<p role="alert">{error}</p>}
    {page?.items.map(a=><article key={a.id}><h3>{names[a.action]??a.action}</h3><p>{a.action==='auto_schedule'?'Otomatik görev':a.actor_name} · {new Date(a.created_at).toLocaleString('tr-TR',{timeZone:'Europe/Istanbul'})}</p><p>{a.reason}</p>
      <details><summary>Eski / yeni değerleri incele</summary><h4>Eski</h4><pre>{JSON.stringify(a.before_value,null,2)}</pre><h4>Yeni</h4><pre>{JSON.stringify(a.after_value,null,2)}</pre></details>
    </article>)}{page?.next&&<button className="btn-secondary" onClick={()=>setCursor(page.next)}>Önceki 20 işlem</button>}{cursor&&<button className="btn-secondary" onClick={()=>setCursor(null)}>En yeni işlemler</button>}
  </section>
}
