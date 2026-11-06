import { api } from './api'
import game from './game'
import auth from './auth'
import archive from './archive'
import leaderboard from './leaderboard'

const app = api()

app.get('/api/health', (c) => {
  c.header('Cache-Control', 'no-store')
  return c.json({ status: 'ok', service: 'doksana' })
})

app.route('/api', auth)
app.route('/api', game)
app.route('/api', archive)
app.route('/api', leaderboard)

app.notFound((c) => c.json({ error: 'Uç nokta bulunamadı.' }, 404))

export default app
