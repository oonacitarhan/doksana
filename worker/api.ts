import { Hono } from 'hono'
import { bodyLimit } from 'hono/body-limit'
import { GameError, type GameEnv } from './http'

export function api() {
  const app = new Hono<GameEnv>()
  app.use('*', async (c, next) => {
    c.header('Cache-Control', 'no-store')
    c.header('X-Content-Type-Options', 'nosniff')
    c.header('Referrer-Policy', 'no-referrer')
    if (!['GET', 'HEAD', 'OPTIONS'].includes(c.req.method) && c.req.header('Origin') !== new URL(c.req.url).origin) {
      throw new GameError(403, 'İstek kaynağı doğrulanamadı.')
    }
    await next()
  })
  app.use('*', (c, next) => bodyLimit({ maxSize: c.req.path.startsWith('/api/yonetim/') ? 131072 : 2048,
    onError: (c) => c.json({ error: 'Gönderim çok büyük.' }, 413) })(c, next))
  app.onError((error, c) => error instanceof GameError
    ? c.json({ error: error.message }, error.status)
    : c.json({ error: 'Oyun hizmetine ulaşılamadı. Yeniden deneyin.' }, 503))
  return app
}
