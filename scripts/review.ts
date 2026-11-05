import { mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { createServer } from 'node:http'
import { createDatabase } from './database.ts'
import { importResearch } from './research.ts'
import { renderReview } from './preview-html.ts'
import type { ReviewQuestion } from './preview-html.ts'

const db = await createDatabase()
let questions: ReviewQuestion[]
try {
  importResearch(db.sql, readFileSync('research/soru_havuzu_35.json', 'utf8'))
  questions = JSON.parse(db.sql(readFileSync('scripts/review-query.sql', 'utf8'))) as ReviewQuestion[]
} finally {
  db.close()
}
const html = renderReview(questions)
mkdirSync('.local', { recursive: true })
writeFileSync('.local/icerik-inceleme.json', JSON.stringify(questions, null, 2))
writeFileSync('.local/icerik-onizleme.html', html)
console.log(`${questions.length} soru, ${questions.reduce((sum, q) => sum + q.answers.length, 0)} cevap; ` +
  `${questions.filter((q) => q.issues.length > 0).length} soruda yayın engeli var.`)
console.log('Önizleme: .local/icerik-onizleme.html · DB içe aktarımı geçici ortamda tamamlandı.')

if (process.argv.includes('--serve')) {
  const server = createServer((request, response) => {
    if (request.url !== '/' || request.method !== 'GET') {
      response.writeHead(404).end('Bulunamadı.')
      return
    }
    response.writeHead(200, {
      'Content-Type': 'text/html; charset=utf-8',
      'Cache-Control': 'no-store',
      'X-Content-Type-Options': 'nosniff',
      'Content-Security-Policy': "default-src 'none'; style-src 'unsafe-inline'; base-uri 'none'; frame-ancestors 'none'",
    }).end(html)
  })
  server.on('error', (error) => { console.error(error.message); process.exitCode = 1 })
  server.listen(4174, '127.0.0.1', () => { console.log('İçerik incelemesi: http://127.0.0.1:4174/') })
  const stop = () => { server.close() }
  process.once('SIGINT', stop).once('SIGTERM', stop)
}
