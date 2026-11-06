import {adminPage} from './admin-page'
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

app.get('/yonetim',adminPage)
app.get('/yonetim/*',adminPage)

app.route('/api', auth)
app.route('/api', deletion)
app.route('/api', game)
app.route('/api', archive)
app.route('/api', leaderboard)
app.route('/api', admin)

app.notFound((c) => c.json({ error: 'Uç nokta bulunamadı.' }, 404))

export default Object.assign(app, { scheduled })
