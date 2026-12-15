interface NativeShare {share?:(data:ShareData)=>Promise<void>;canShare?:(data:ShareData)=>boolean}
export function canNativeShare(native?:NativeShare|null):boolean{return typeof native?.share==='function'}
export async function sendShare(file:File|null,model:{text:string;url:string},native:NativeShare):Promise<'shared'|'cancelled'|'unsupported'|'failed'>{
  if(!canNativeShare(native)||!native.share)return'unsupported'
  try{
    let files=false
    try{files=Boolean(file&&native.canShare?.({files:[file]}))}catch{/* Metin yolu ayrıca denenebilir. */}
    await native.share(files&&file?{title:'Doksana',text:model.text,files:[file]}:{title:'Doksana',text:model.text,url:model.url})
    return'shared'
  }catch(error){return error instanceof Error&&error.name==='AbortError'?'cancelled':'failed'}
}
