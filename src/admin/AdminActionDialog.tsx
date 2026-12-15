import{useEffect,useId,useRef}from'react'

export interface AdminActionDialogProps{
  open:boolean
  title:string
  description:string
  details?:string[]
  confirmLabel:string
  cancelLabel?:string
  requireReason?:boolean
  reason?:string
  reasonError?:string
  onReasonChange?:(value:string)=>void
  busy?:boolean
  onConfirm:()=>void|Promise<void>
  onCancel:()=>void
}

export default function AdminActionDialog({
  open,
  title,
  description,
  details,
  confirmLabel,
  cancelLabel='Vazgeç',
  requireReason=false,
  reason='',
  reasonError='',
  onReasonChange,
  busy=false,
  onConfirm,
  onCancel,
}:AdminActionDialogProps){
  const dialogRef=useRef<HTMLDialogElement>(null)
  const titleId=useId()
  const descId=useId()
  const reasonErrorId=useId()

  useEffect(()=>{
    const dialog=dialogRef.current
    if(!dialog)return
    if(open){
      if(!dialog.open&&typeof dialog.showModal==='function')dialog.showModal()
    }else if(dialog.open){
      dialog.close()
    }
  },[open])

  return(
    <dialog
      ref={dialogRef}
      className="admin-dialog"
      aria-labelledby={titleId}
      aria-describedby={descId}
      onCancel={event=>{
        event.preventDefault()
        if(!busy)onCancel()
      }}
    >
      <form
        noValidate
        onSubmit={event=>{
          event.preventDefault()
          void onConfirm()
        }}
      >
        <h2 id={titleId}>{title}</h2>
        <p id={descId}>{description}</p>
        {details&&details.length>0&&(
          <ul className="admin-dialog-details">
            {details.map((item,index)=><li key={index}>{item}</li>)}
          </ul>
        )}
        {requireReason&&(
          <label>
            İşlem gerekçesi
            <input
              required
              minLength={3}
              maxLength={500}
              disabled={busy}
              value={reason}
              aria-invalid={reasonError?'true':undefined}
              aria-describedby={reasonError?reasonErrorId:undefined}
              onChange={event=>onReasonChange?.(event.target.value)}
            />
            {reasonError?<span id={reasonErrorId} className="field-error" role="alert">{reasonError}</span>:<span className="field-hint">En az 3, en fazla 500 karakterlik gerekçe gir.</span>}
          </label>
        )}
        <div className="admin-dialog-actions">
          <button type="button" disabled={busy} onClick={onCancel}>{cancelLabel}</button>
          <button type="submit" disabled={busy}>{confirmLabel}</button>
        </div>
      </form>
    </dialog>
  )
}
