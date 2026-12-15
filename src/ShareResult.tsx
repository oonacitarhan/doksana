import{useEffect,useMemo,useRef,useState}from'react'
import type{GameState}from'../shared/game'
import type{RoundPercentile}from'../shared/performance'
import{shareModel}from'./share'
import{resultPng}from'./share-canvas'
import{sendShare}from'./share-actions'
import'./share.css'
/** Üst bileşen tur/revizyon anahtarı verir; her tamamlanmış sürüm ayrı PNG'dir. */
export default function ShareResult({state,percentile}:{state:GameState;percentile?:RoundPercentile|null}){
  const model=useMemo(()=>shareModel(state,window.location.origin,percentile),[state,percentile])
  const canvas=useRef<HTMLCanvasElement>(null)
  const[image,setImage]=useState<{file:File;url:string}|null>(null)
  const[failed,setFailed]=useState(false),[message,setMessage]=useState('')
  useEffect(()=>{
    let active=true,url:string|undefined
    if(canvas.current)void resultPng(canvas.current,model).then(blob=>{
      if(!active)return
      url=URL.createObjectURL(blob);setImage({file:new File([blob],model.filename,{type:'image/png'}),url});setFailed(false)
    }).catch(()=>{if(active)setFailed(true)})
    return()=>{active=false;if(url)URL.revokeObjectURL(url)}
  },[model])
  async function share(){
    const result=await sendShare(image?.file??null,model,navigator)
    setMessage(result==='shared'?'Paylaşım sistemine iletildi.':result==='cancelled'?'Paylaşım iptal edildi.':'Yerel paylaşım açılamadı. PNG’yi indirebilir veya metni kopyalayabilirsin.')
  }
  async function copy(){
    try{if(!navigator.clipboard?.writeText)throw new Error();await navigator.clipboard.writeText(model.text);setMessage('Paylaşım metni kopyalandı.')}
    catch{setMessage('Otomatik kopyalama açılamadı. Aşağıdaki metni seçip kopyalayabilirsin.')}
  }
  return<section className="share-result" aria-labelledby="share-title">
    <h3 id="share-title">Sonucunu paylaş</h3><p>Cevap isimleri görsele ve paylaşım metnine eklenmez.</p>
    <div className="share-actions"><button type="button" disabled={!image&&!failed} onClick={()=>void share()}>Sonucu paylaş</button>
      {image?<a href={image.url} download={model.filename}>PNG indir</a>:<span>{failed?'Görsel oluşturulamadı.':'Görsel hazırlanıyor…'}</span>}
      <button type="button" onClick={()=>void copy()}>Metni kopyala</button></div>
    <p role="status">{message}</p>
    <details><summary>1080 × 1920 görseli önizle</summary><canvas ref={canvas} width={1080} height={1920} role="img" aria-label={`${model.dateLabel}, ${model.total}/500 puan, beş vuruşun paylaşım özeti`}/></details>
    <label htmlFor="share-text">Paylaşım metni</label><textarea id="share-text" value={model.text} readOnly rows={6}/>
  </section>
}
