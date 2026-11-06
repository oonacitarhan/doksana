import { readFileSync } from 'node:fs'
/** Açık komutla, yalnız boş uygulama havuzunda ve is_demo=true sentetik yayınlar. */
export function betaDemoSql(){
  const parts=['prototype','daily-content','daily-schedule'].map(name=>{
    const source=readFileSync(`tests/fixtures/${name}.sql`,'utf8')
    if(!/^\s*(?:--[^\n]*\n)*begin;/i.test(source)||!/commit;\s*$/i.test(source))throw new Error('Sentetik fixture işlemi geçersiz.')
    return source.replace(/^\s*(?:--[^\n]*\n)*begin;/i,'').replace(/commit;\s*$/i,'')
  })
  return `begin;select pg_advisory_xact_lock(hashtextextended('doksana:beta-demo',4196));
    do $$begin if exists(select 1 from doksana_content.questions)or exists(select 1 from doksana_game.daily_publications)then raise exception 'Beta demo kurulumu yalnız boş havuza uygulanır.';end if;end;$$;
    ${parts.join('\n')}
    commit;`
}
