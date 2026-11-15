import { useEffect, useState } from 'react'
import { request } from '../api'
import { parseOperations, type Operations } from '../../shared/operations'
export default function OperationsPanel({revision}:{revision:number}) {
  const [data,setData]=useState<(Operations&{deletion_available:boolean;storage_warning_bytes:number})|null>(null)
  const [error,setError]=useState('')
  useEffect(()=>{
    let active=true
    request('/api/yonetim/isletim').then(({value:v})=>{
      if(active){const d=v as Record<string,unknown>;setData({...parseOperations(v),deletion_available:d.deletion_available===true,storage_warning_bytes:typeof d.storage_warning_bytes==='number'?d.storage_warning_bytes:400000000});setError('')}
    }).catch(()=>{if(active){setData(null);setError('İşletim raporu alınamadı. Yetkini ve bağlantını kontrol et.')}})
    return()=>{active=false}
  },[revision])
  if(!data)return <p role={error?'alert':'status'}>{error||'İşletim durumu yükleniyor…'}</p>
  const stale=data.tasks.filter(t=>!t.completed_at||Date.parse(data.checked_at)-Date.parse(t.completed_at)>25*60*1000||t.remaining)
  const names:Record<string,string>={schedule:'Otomatik günlük beşli',close_official:'Gün kapanışı',retention:'Saklama temizliği',rates:'İstek sayaçları',guests:'Misafir temizliği'}
  return <section aria-label="İşletim durumu"><h2>İşletim durumu</h2><p>Kontrol zamanı: {new Date(data.checked_at).toLocaleString('tr-TR',{timeZone:'Europe/Istanbul'})}. Güncel durumu görmek için yönetimi yeniden yükle.</p>
    {!!stale.length&&<p role="alert">Düzenli bakım eksik, gecikmiş veya sırada kalan kayıt var. Görev günlüklerini kontrol et.</p>}
    {data.database_bytes>=data.storage_warning_bytes&&<p role="alert">DB boyutu uyarı eşiğine ulaştı. Sağlayıcı kotasını ve planı kontrol et.</p>}
    {!!data.missing_days.length&&<p role="alert">Bugün ve planlama ufkunda {data.missing_days.length} günün gerçek yayını eksik: {data.missing_days.join(', ')}.</p>}
    <p>DB boyutu: {(data.database_bytes/1000000).toFixed(1)} MB · Uyarı eşiği: {(data.storage_warning_bytes/1000000).toFixed(0)} MB.</p>
    <ul>{data.tasks.map(t=><li key={t.task}>{names[t.task]}: {t.completed_at?new Date(t.completed_at).toLocaleString('tr-TR',{timeZone:'Europe/Istanbul'}):'Henüz çalışmadı'}{t.remaining?' · Bekleyen kayıt var':''}</li>)}</ul>
    <p>Bekleyenler (sayaç başına en fazla 1001): {data.expired_submissions} gönderim, {data.overdue_guests} misafir, {data.closed_rounds} kapanmış tur, {data.pending_deletions} hesap silme.</p>
    <p>Hesap silme bağlantısı: {data.deletion_available?'Hazır':'Kapalı; sağlayıcı ayarları gerekiyor'}.</p>
    <p>Sağlayıcı harcama ve aylık istek kotası bu ekranda ölçülmez. Cloudflare/Supabase panelindeki kullanım ve fatura uyarılarını ayrıca kontrol et. Üç kişilik beta Free + Free; genel yayın öncesi Paid + Pro.</p>
  </section>
}
