import { createHash } from 'node:crypto'

/** Değerler SQL metnine katılmaz; JSON ve digest COPY CSV verisi olarak taşınır. */
export function importResearch(sql: (input: string) => string, source: string) {
  const document = JSON.stringify(JSON.parse(source))
  const digest = createHash('sha256').update(document).digest('hex')
  const csv = `"${document.replaceAll('"', '""')}",${digest}`
  return JSON.parse(sql(`begin;
    create temporary table research_input (document jsonb, digest text) on commit drop;
    copy research_input from stdin with (format csv);
${csv}
\\.
    select doksana_content.import_research(document, digest) from research_input;
    commit;`)) as { digest: string; imported: boolean }
}
