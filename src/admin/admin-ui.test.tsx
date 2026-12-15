import{it,expect}from'vitest'
import{renderToStaticMarkup}from'react-dom/server'
import AdminActionDialog from'./AdminActionDialog'
import VersionEditor from'./VersionEditor'
import type{AdminVersion}from'../../shared/admin'

it('AdminActionDialog gerekçe alanı ve hata mesajını doğru işler',()=>{
  const html=renderToStaticMarkup(
    <AdminActionDialog
      open
      title="Beşliyi planla"
      description="2026-11-15 tarihli beşli planlanacak."
      details={['Hedef tarih: 2026-11-15']}
      confirmLabel="Onayla ve planla"
      cancelLabel="Vazgeç"
      requireReason
      reason="ab"
      reasonError="İşlem gerekçesi en az 3 karakter olmalıdır."
      onReasonChange={()=>{}}
      onConfirm={()=>{}}
      onCancel={()=>{}}
    />,
  )
  expect(html).toContain('<dialog')
  expect(html).toContain('Beşliyi planla')
  expect(html).toContain('Hedef tarih: 2026-11-15')
  expect(html).toContain('İşlem gerekçesi')
  expect(html).toContain('İşlem gerekçesi en az 3 karakter olmalıdır.')
  expect(html).toContain('Onayla ve planla')
  expect(html).toContain('Vazgeç')
})

it('VersionEditor kaydetme formunun içinde işlem gerekçesi alanını gösterir',()=>{
  const version={
    id:crypto.randomUUID(),
    key:'Q1',
    topic:'Süper Lig',
    pool_group:'primary',
    revision:1,
    editor_revision:0,
    status:'draft',
    prompt:'Test sorusu',
    scope_note:'Test kapsamı',
    editor_note:'',
    checks:{scope:true,answers:true,aliases:true,evidence:true},
    answers:[],
    sources:[],
    issues:[],
    versions:[],
  }as AdminVersion
  const html=renderToStaticMarkup(<VersionEditor version={version} disabled={false} command={async()=>true} onDirty={()=>{}}/>)
  expect(html).toContain('İşlem gerekçesi')
  expect(html).toContain('Soruyu kaydet')
})
