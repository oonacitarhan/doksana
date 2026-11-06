import{it,expect}from'vitest'
import{loadAllQuestions}from'./options'
it('20+20+10 soruyu takvime eksiksiz yükler',async()=>{let n=0;const result=await loadAllQuestions(async()=>{const count=n<2?20:10;const page={items:Array.from({length:count},(_,i)=>({id:String(n*20+i)})),next:n<2?String(n+1):null};n++;return page});expect(result).toHaveLength(50);expect(n).toBe(3)})
it('tekrarlanan imleçte sonsuz istek döngüsünü reddeder',async()=>{await expect(loadAllQuestions(async()=>({items:[],next:'same'}))).rejects.toThrow()})
