export interface ReviewQuestion {
  key: string
  revision: number
  prompt: string
  scope_note: string
  editor_note: string
  issues: string[]
  collisions: string[]
  answers: {
    display_name: string
    points: number | null
    spellings: { spelling: string; normalized_key: string; approved: boolean; ambiguous: boolean }[]
  }[]
  evidence: { title: string; url: string; checked_on: string; review_note: string }[]
}

function escape(value: string | number) {
  const entities: Record<string, string> = { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }
  return String(value).replace(/[&<>"']/g, (character) => entities[character])
}

export function renderReview(questions: ReviewQuestion[]) {
  return `<!doctype html><html lang="tr"><meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Doksana — İçerik incelemesi</title>
  <style>
  :root{font:16px/1.6 system-ui,sans-serif;color:#eef3f8;background:#0b1420}body{max-width:1100px;margin:auto;padding:24px}
  a{color:#72d6f1;overflow-wrap:anywhere}a:focus-visible{outline:3px solid #ffd166}h1,h2{line-height:1.25}
  h1{color:#ffd166}section{border-top:1px solid #536577;margin-top:32px;padding-top:20px}small{color:#bccbd8}
  .issues{border-left:3px solid #ffd166;padding:12px 28px;background:#182637}.scroll{overflow:auto}
  table{border-collapse:collapse;width:100%}th,td{text-align:left;vertical-align:top;padding:12px;border-bottom:1px solid #35485a}
  td:first-child{min-width:160px}td:last-child{min-width:240px}code{overflow-wrap:anywhere}summary{cursor:pointer;color:#ffd166}
  nav{display:flex;flex-wrap:wrap;gap:14px}ol{padding-left:22px}li{margin:6px 0}p{overflow-wrap:anywhere}
  </style><main><h1>Doksana — İçerik incelemesi</h1>
  <p>${questions.length} soru · ${questions.reduce((sum, q) => sum + q.answers.length, 0)} cevap kaydı.</p>
  <p>İnceleme verisi. Eksik puanlar atanmış sayılmaz; bu ekran içerik yayımlamaz. Kaynaklar yeniden doğrulanmış değildir.</p>
  <nav aria-label="Sorular">${questions.map((q) => `<a href="#${escape(q.key)}">${escape(q.key)}</a>`).join('')}</nav>
  ${questions.map((q) => `<section id="${escape(q.key)}"><h2>${escape(q.key)} · Sürüm ${q.revision}</h2>
    <p><strong>${escape(q.prompt)}</strong></p><p><b>Kapsam:</b> ${escape(q.scope_note)}</p>
    ${q.editor_note ? `<p><b>Editör notu:</b> ${escape(q.editor_note)}</p>` : ''}
    <ul class="issues">${q.issues.map((issue) => `<li>${escape(issue)}</li>`).join('') || '<li>Teknik yayın kontrolleri tamam.</li>'}</ul>
    <p><b>Alias çakışmaları:</b> ${q.collisions.map(escape).join(', ') || 'Bulunmadı.'}</p>
    <div class="scroll"><table><thead><tr><th>Kanonik cevap</th><th>Puan</th><th>Yazım ve DB anahtarı</th></tr></thead><tbody>
    ${q.answers.map((a) => `<tr><td>${escape(a.display_name)}</td><td>${a.points === null ? 'Atanmadı' : escape(a.points)}</td><td>
      ${a.spellings.map((s) => `${escape(s.spelling)} → <code>${escape(s.normalized_key)}</code>
        <small>(${s.approved ? 'Onaylı' : s.ambiguous ? 'Belirsiz; tam ad istenir' : 'İnceleme bekliyor'})</small>`).join('<br>')}</td></tr>`).join('')}
    </tbody></table></div><details><summary>Kaynaklar (${q.evidence.length})</summary><ol>
    ${q.evidence.map((e) => `<li>${/^https:\/\//.test(e.url) ? `<a href="${escape(e.url)}" rel="noreferrer">${escape(e.title)}</a>` : escape(e.title)}
      <small> · Kayıtlı kontrol: ${escape(e.checked_on)}</small><p>${escape(e.review_note)}</p></li>`).join('')}
    </ol></details></section>`).join('')}</main></html>`
}
