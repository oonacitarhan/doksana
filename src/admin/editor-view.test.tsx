import{it,expect}from'vitest'
import{renderToStaticMarkup}from'react-dom/server'
import Editor from'./VersionEditor'
import type{AdminVersion}from'../../shared/admin'
it('kaynak, inceleme onayı ve yeni revizyon akışını göstermez',()=>{const version={id:crypto.randomUUID(),key:'TEST',topic:'Test',pool_group:'primary',revision:1,editor_revision:0,status:'draft',prompt:'Test sorusu',scope_note:'Test kapsamı',editor_note:'',checks:{scope:true,answers:true,aliases:true,evidence:true},answers:[],sources:[],issues:[],versions:[]}as AdminVersion;const html=renderToStaticMarkup(<Editor version={version} disabled={false} command={async()=>{}} onDirty={()=>{}}/>);for(const text of ['Kaynaklar','İnceleme onayı','Yeni revizyon oluştur','Sürümü doğrula ve kilitle'])expect(html).not.toContain(text);expect(html).toContain('Yayına hazır')})
