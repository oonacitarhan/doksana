import { Hono } from 'hono'
import game from './game'
import type { GameBindings } from './game'

const app = new Hono<{ Bindings: GameBindings }>()

app.get('/api/health', (c) => {
  c.header('Cache-Control', 'no-store')
  return c.json({ status: 'ok', service: 'doksana' })
})

app.route('/api', game)

app.notFound((c) => c.json({ error: 'Uç nokta bulunamadı.' }, 404))

export default app
