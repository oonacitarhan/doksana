import { createHmac, randomBytes } from 'node:crypto'
import { spawnSync } from 'node:child_process'
import { readFileSync } from 'node:fs'
import { setTimeout } from 'node:timers/promises'
import { createDatabase } from './database.ts'

const image = 'postgrest/postgrest:v16.5@sha256:1347d7552b88f17832912c06afbf7c43209af6eeeb60834b04aae12c9bd9d5cc'
function docker(args: string[]) {
  const result = spawnSync('docker', args, { encoding: 'utf8' })
  if (result.error) throw result.error
  if (result.status !== 0) throw new Error(result.stderr || 'Yerel RPC işlemi başarısız.')
  return result.stdout.trim()
}

/** PostgREST dışarıya açılmaz; yalnız rastgele bir loopback portu yayımlanır. */
export async function createLocalGame() {
  const suffix = `${process.pid}-${Date.now()}`
  const network = `doksana-game-${suffix}`
  const rest = `doksana-rpc-${suffix}`
  docker(['network', 'create', network])
  let db: Awaited<ReturnType<typeof createDatabase>> | undefined
  let restStarted = false
  let closed = false
  let initializing = true
  let stopRequested = false
  const detachSignals = () => { process.off('SIGINT', onSignal).off('SIGTERM', onSignal) }
  const close = () => {
    if (closed) return
    closed = true
    detachSignals()
    if (restStarted) docker(['stop', '--time', '2', rest])
    db?.close()
    docker(['network', 'rm', network])
  }
  const onSignal = () => {
    stopRequested = true
    if (!initializing) { close(); process.exit(130) }
  }
  process.once('SIGINT', onSignal).once('SIGTERM', onSignal)
  try {
    const databasePassword = randomBytes(32).toString('hex')
    db = await createDatabase(network, false, databasePassword)
    if (stopRequested) throw new Error('Yerel oyun başlangıcı durduruldu.')
    // Köprü ağındaki DB bağlantısı da parola ister; API yetkisi ayrıca JWT'den gelir.
    db.sql(`create role doksana_authenticator login noinherit;
      grant anon, service_role to doksana_authenticator;`)
    db.sql(`begin; create temporary table local_credential (value text) on commit drop;
      copy local_credential from stdin with (format csv);
${databasePassword}
\\.
      do $$ begin execute format('alter role doksana_authenticator password %L',
        (select value from local_credential)); end $$; commit;`)
    for (const file of ['prototype', 'daily-content', 'daily-schedule']) {
      db.sql(readFileSync(`tests/fixtures/${file}.sql`, 'utf8'))
    }
    const secret = randomBytes(48).toString('hex')
    const header = Buffer.from(JSON.stringify({ alg: 'HS256', typ: 'JWT' })).toString('base64url')
    const payload = Buffer.from(JSON.stringify({ role: 'service_role', exp: Math.floor(Date.now() / 1000) + 86400 })).toString('base64url')
    const signature = createHmac('sha256', secret).update(`${header}.${payload}`).digest('base64url')
    const serviceKey = `${header}.${payload}.${signature}`
    docker(['run', '--detach', '--rm', '--name', rest, '--network', network,
      '--publish', '127.0.0.1::3000', '--read-only', '--cap-drop', 'ALL',
      '--security-opt', 'no-new-privileges', '--pids-limit', '128', '--memory', '256m',
      '--env', `PGRST_DB_URI=postgresql://doksana_authenticator:${databasePassword}@${db.name}:5432/postgres`,
      '--env', 'PGRST_DB_SCHEMAS=public', '--env', 'PGRST_DB_ANON_ROLE=anon',
      '--env', `PGRST_JWT_SECRET=${secret}`, '--env', 'PGRST_LOG_LEVEL=crit', '--env', 'GHCRTS=-N2', image])
    restStarted = true
    const port = docker(['port', rest, '3000/tcp']).split(':').at(-1)!
    const rpcUrl = `http://127.0.0.1:${port}/rpc`
    let ready = false
    for (let attempt = 0; attempt < 100; attempt++) {
      if (stopRequested) throw new Error('Yerel oyun başlangıcı durduruldu.')
      try { if ((await fetch(`http://127.0.0.1:${port}/`)).ok) { ready = true; break } } catch { /* Başlangıç bekleniyor. */ }
      await setTimeout(100)
    }
    if (!ready) throw new Error('PostgREST başlatılamadı.')
    initializing = false
    return { db, rpcUrl, serviceKey, close, detachSignals }
  } catch (error) { close(); throw error }
}
