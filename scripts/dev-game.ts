import { spawn } from 'node:child_process'
import { parseEnv } from 'node:util'
import { existsSync, mkdirSync, readFileSync, writeFileSync, unlinkSync, rmdirSync } from 'node:fs'
import { resolve } from 'node:path'
import { createLocalGame } from './local-game.ts'

const game = await createLocalGame()
const directory = resolve(`.local/game-${process.pid}-${Date.now()}`)
mkdirSync(directory, { recursive: true, mode: 0o700 })
const configPath = `${directory}/wrangler.json`
const config = JSON.parse(readFileSync('wrangler.jsonc', 'utf8'))
config.main = resolve('worker/index.ts')
const authVars = existsSync('.dev.vars') ? parseEnv(readFileSync('.dev.vars', 'utf8')) : {}
const allowed = ['SUPABASE_URL', 'AUTH_PUBLISHABLE_KEY', 'SESSION_ENCRYPTION_KEY', 'APP_ORIGIN', 'RATE_LIMIT_SECRET', 'DB_SIZE_WARNING_BYTES']
config.vars = { ...Object.fromEntries(allowed.filter((key) => authVars[key]).map((key) => [key, authVars[key]])), DATABASE_RPC_URL: game.rpcUrl, DATABASE_SERVICE_KEY: game.serviceKey, LOCAL_PROTOTYPE: 'true' }
delete config.$schema
writeFileSync(configPath, JSON.stringify(config), { mode: 0o600 })

const child = spawn(process.execPath, ['node_modules/vite/bin/vite.js', '--host', '127.0.0.1'], {
  stdio: 'inherit', env: { ...process.env, CLOUDFLARE_VITE_WRANGLER_CONFIG_PATH: configPath, WRANGLER_SEND_METRICS: 'false' },
})
let cleaned = false
const cleanup = () => {
  if (cleaned) return
  cleaned = true
  game.close()
  unlinkSync(configPath)
  rmdirSync(directory)
}
// Çocuk kapandıktan sonra ona ait yapılandırma ve yalnız bu oturumun DB'si silinir.
child.on('exit', (code) => { cleanup(); process.exitCode = code ?? 0 })
child.on('error', (error) => { console.error(error.message); cleanup(); process.exitCode = 1 })
game.detachSignals()
process.once('SIGINT', () => child.kill('SIGINT')).once('SIGTERM', () => child.kill('SIGTERM'))
console.log('Sentetik günlük beşli başlatılıyor. Bu geçici ortam kamu sıralamasına sonuç yazmaz.')
