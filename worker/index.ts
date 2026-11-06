import { api } from './api'
import { scheduled } from './maintenance'
import game from './game'
import auth from './auth'
import archive from './archive'
import leaderboard from './leaderboard'
import admin from './admin'
import deletion from './deletion'

const app = api()

app.get('/api/health', (c) => {
  c.header('Cache-Control', 'no-store')
  return c.json({ status: 'ok', service: 'doksana' })
})

app.route('/api', auth)
app.route('/api', deletion)
app.route('/api', game)
app.route('/api', archive)
app.route('/api', leaderboard)
app.route('/api', admin)

app.notFound(async (c) => {
  if (c.env?.BETA_MODE === 'closed' && !c.req.path.startsWith('/api') && c.env.ASSETS) {
    const response = await c.env.ASSETS.fetch(c.req.raw)
    c.header('Content-Security-Policy', response.headers.get('Content-Security-Policy') ?? "default-src 'none'")
    c.header('X-Robots-Tag', 'noindex, nofollow, noarchive')
    const headers = new Headers(response.headers)
    for (const [key, value] of c.res.headers) headers.set(key, value)
    headers.set('Cache-Control', 'no-store')
    return new Response(response.body, { status: response.status, headers })
  }
  return c.json({ error: 'Uç nokta bulunamadı.' }, 404)
})

export default Object.assign(app, { scheduled })
