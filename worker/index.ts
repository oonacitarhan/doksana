import { Hono } from 'hono'

const app = new Hono()

app.get('/api/health', (c) => {
  c.header('Cache-Control', 'no-store')
  return c.json({ status: 'ok', service: 'doksana' })
})

app.notFound((c) => c.json({ error: 'Uç nokta bulunamadı.' }, 404))

export default app
