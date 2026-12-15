import{describe,it,expect}from'vitest'
import{diffAuditValues}from'./auditDiff'

describe('diffAuditValues',()=>{
  it('değişmeyen nesneler için boş liste döner',()=>{
    const value={prompt:'Soru',scope_note:'Kapsam',checks:{scope:true,answers:false}}
    expect(diffAuditValues(value,{...value,checks:{...value.checks}})).toEqual([])
  })

  it('temel alan değişikliklerini ve iç içe nesneleri Türkçe etiketlerle listeler',()=>{
    const before={prompt:'Eski soru',scope_note:'2020-2025',editor_revision:1,checks:{scope:false,answers:true}}
    const after={prompt:'Yeni soru',scope_note:'2020-2025',editor_revision:2,checks:{scope:true,answers:true}}
    const diffs=diffAuditValues(before,after)
    expect(diffs).toEqual([
      {path:'prompt',label:'Soru metni',kind:'changed',before:'Eski soru',after:'Yeni soru'},
      {path:'editor_revision',label:'Düzenleme sürümü',kind:'changed',before:'1',after:'2'},
      {path:'checks.scope',label:'Kontroller → Kapsam',kind:'changed',before:'Hayır',after:'Evet'},
    ])
  })

  it('cevap dizisinde kimliğe göre yalnızca değişen, eklenen veya çıkarılan cevabı gösterir',()=>{
    const before={
      answers:[
        {id:'a1',display_name:'Gheorghe Hagi',tier:3},
        {id:'a2',display_name:'Alex de Souza',tier:2},
      ],
    }
    const after={
      answers:[
        {id:'a1',display_name:'Gheorghe Hagi',tier:4},
        {id:'a3',display_name:'Sergen Yalçın',tier:5},
      ],
    }
    const diffs=diffAuditValues(before,after)
    expect(diffs).toEqual([
      {path:'answers[Gheorghe Hagi].tier',label:'Cevaplar (Gheorghe Hagi) → Puan kademesi',kind:'changed',before:'3',after:'4'},
      {path:'answers[Alex de Souza]',label:'Cevaplar (Alex de Souza)',kind:'removed',before:'Alex de Souza',after:null},
      {path:'answers[Sergen Yalçın]',label:'Cevaplar (Sergen Yalçın)',kind:'added',before:null,after:'Sergen Yalçın'},
    ])
  })

  it('yayın takvimi sorularını sıra numarasına göre karşılaştırır',()=>{
    const before={
      play_date:'2026-11-10',
      questions:[
        {position:1,key:'Q1',prompt:'Birinci'},
        {position:2,key:'Q2',prompt:'İkinci'},
      ],
    }
    const after={
      play_date:'2026-11-10',
      questions:[
        {position:1,key:'Q1',prompt:'Birinci'},
        {position:2,key:'Q9',prompt:'Dokuzuncu'},
      ],
    }
    const diffs=diffAuditValues(before,after)
    expect(diffs).toEqual([
      {path:'questions[2. sıra].key',label:'Sorular (2. sıra) → Soru anahtarı',kind:'changed',before:'Q2',after:'Q9'},
      {path:'questions[2. sıra].prompt',label:'Sorular (2. sıra) → Soru metni',kind:'changed',before:'İkinci',after:'Dokuzuncu'},
    ])
  })

  it('yeni oluşturulan kayıtlar için eklenen alanları listeler',()=>{
    const diffs=diffAuditValues(null,{key:'Q99',topic:'Millî takım',is_demo:false})
    expect(diffs).toEqual([
      {path:'key',label:'Soru anahtarı',kind:'added',before:null,after:'Q99'},
      {path:'topic',label:'Konu',kind:'added',before:null,after:'Millî takım'},
      {path:'is_demo',label:'Sentetik deneme',kind:'added',before:null,after:'Hayır'},
    ])
  })
})
