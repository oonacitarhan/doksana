import type{Page}from'../../shared/admin'
export async function loadAllQuestions<T>(read:(cursor:string|null)=>Promise<Page<T>>):Promise<T[]>{
 const items:T[]=[],seen=new Set<string>();let cursor:string|null=null
 do{const page=await read(cursor);items.push(...page.items);cursor=page.next;if(items.length>10000||cursor&&seen.has(cursor))throw new Error('Soru listesi tamamlanamadı.');if(cursor)seen.add(cursor)}while(cursor)
 return items
}
