import { spawn, spawnSync } from 'node:child_process'
import { readFileSync, readdirSync } from 'node:fs'
import { setTimeout } from 'node:timers/promises'

const image = 'postgres:16-alpine@sha256:0cefaabd882e42bcb2a2f3dc56d3ce4770560ba62fd7f197f1a2e008fd5731ab'
export const POSTGRES_17_IMAGE = 'postgres:17-alpine@sha256:3540c0362c809df084ffac0ae69fe794515f9de92692f02178bcdce0ef0302ac'

export function docker(args: string[], { input, maxMiB = 8, fallbackError }: { input?: string; maxMiB?: 8 | 32; fallbackError?: string } = {}) {
  const result = spawnSync('docker', args, { input, encoding: 'utf8', maxBuffer: maxMiB * 1024 * 1024 })
  if (result.error) throw result.error
  if (result.status !== 0) throw new Error(result.stderr || (fallbackError ?? result.stdout))
  return result.stdout.trim()
}

/** Yalnız bu süreç için ağsız, geçici PostgreSQL; mevcut DB'lere bağlanmaz. */
export async function createDatabase(network = 'none', manageSignals = true, password?: string, throughMigration?: string, serverMajor: 16 | 17 = 16) {
  const name = `doksana-content-${process.pid}-${Date.now()}`
  const auth = password ? ['--env', `POSTGRES_PASSWORD=${password}`, '--env', 'POSTGRES_HOST_AUTH_METHOD=scram-sha-256',
    '--env', 'POSTGRES_INITDB_ARGS=--auth-host=scram-sha-256'] : ['--env', 'POSTGRES_HOST_AUTH_METHOD=trust']
  docker(['run', '--detach', '--rm', '--name', name, '--network', network,
    '--user', 'postgres', '--read-only', '--cap-drop', 'ALL',
    '--security-opt', 'no-new-privileges', '--pids-limit', '128', '--memory', '512m',
    '--tmpfs', '/var/lib/postgresql/data:rw,mode=1777',
    '--tmpfs', '/var/run/postgresql:rw,mode=1777', '--tmpfs', '/tmp:rw,mode=1777',
    '--env', 'PGDATA=/var/lib/postgresql/data/pgdata',
    ...auth, serverMajor === 17 ? POSTGRES_17_IMAGE : image])

  const credentials = password ? ['-e', `PGPASSWORD=${password}`] : []
  const sql = (input: string, maxMiB: 8 | 32 = 8) => docker(['exec', '-i', ...credentials, name, 'psql', '-X', '-q', '-A', '-t',
    '-v', 'ON_ERROR_STOP=1', '-h', '127.0.0.1', '-U', 'postgres'], { input, maxMiB })
  const sqlAsync = (input: string, applicationName: string) => new Promise<string>((resolve, reject) => {
    const child = spawn('docker', ['exec', '-i', ...credentials, '-e', `PGAPPNAME=${applicationName}`, name,
      'psql', '-X', '-q', '-A', '-t', '-v', 'ON_ERROR_STOP=1', '-h', '127.0.0.1', '-U', 'postgres'])
    let stdout = ''; let stderr = ''
    child.stdout.setEncoding('utf8').on('data', (chunk: string) => { stdout += chunk })
    child.stderr.setEncoding('utf8').on('data', (chunk: string) => { stderr += chunk })
    child.on('error', reject)
    child.on('close', (code) => { if (code === 0) resolve(stdout.trim()); else reject(new Error(stderr)) })
    child.stdin.end(input)
  })
  let closed = false
  const onSignal = () => { close(); process.exit(130) }
  const close = () => {
    if (closed) return
    closed = true
    process.off('SIGINT', onSignal).off('SIGTERM', onSignal)
    docker(['stop', '--time', '2', name])
  }
  if (manageSignals) process.once('SIGINT', onSignal).once('SIGTERM', onSignal)
  try {
    let ready = false
    // İmajın initdb sırasında açtığı geçici sunucu yalnız socket dinler.
    // TCP kontrolü, migration'ın asıl sunucu başlamadan çalışmasını önler.
    for (let attempt = 0; attempt < 100; attempt++) {
      try { sql('select 1;'); ready = true; break } catch { await setTimeout(100) }
    }
    if (!ready) throw new Error('Yerel PostgreSQL başlatılamadı.')
    // Supabase'de bulunan API rolleri; burada yalnız PostgreSQL yetkileri sınanır.
    sql('create role anon nologin; create role authenticated nologin; create role service_role nologin;')
    const migrations = readdirSync('supabase/migrations')
      .filter((file) => file.endsWith('.sql') && (!throughMigration || file <= throughMigration)).sort()
    for (const file of migrations) sql(readFileSync(`supabase/migrations/${file}`, 'utf8'))
    return { name, sql, sqlAsync, close }
  } catch (error) {
    close()
    throw error
  }
}
