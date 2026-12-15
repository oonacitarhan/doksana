import { beforeEach, expect, it, vi } from 'vitest'

const { spawnSync } = vi.hoisted(() => ({ spawnSync: vi.fn() }))

vi.mock('node:child_process', async (importOriginal) => {
  const actual = await importOriginal<typeof import('node:child_process')>()
  return { ...actual, spawnSync }
})

import { docker, POSTGRES_17_IMAGE } from './database.ts'

beforeEach(() => {
  spawnSync.mockReset()
})

it('sabit PostgreSQL 17 imaj özetini dışa aktarır', () => {
  expect(POSTGRES_17_IMAGE).toBe('postgres:17-alpine@sha256:3540c0362c809df084ffac0ae69fe794515f9de92692f02178bcdce0ef0302ac')
})

it('docker çıktısını kırpar ve input ile maxBuffer seçeneklerini iletir', () => {
  spawnSync.mockReturnValue({ status: 0, stdout: '  ok\n', stderr: '' })

  expect(docker(['ps', '-q'])).toBe('ok')
  expect(spawnSync).toHaveBeenCalledWith('docker', ['ps', '-q'], {
    input: undefined,
    encoding: 'utf8',
    maxBuffer: 8 * 1024 * 1024,
  })

  spawnSync.mockReturnValue({ status: 0, stdout: '1\n', stderr: '' })
  expect(docker(['exec', '-i', 'db', 'psql'], { input: 'select 1;', maxMiB: 32 })).toBe('1')
  expect(spawnSync).toHaveBeenLastCalledWith('docker', ['exec', '-i', 'db', 'psql'], {
    input: 'select 1;',
    encoding: 'utf8',
    maxBuffer: 32 * 1024 * 1024,
  })
})

it('spawnSync hata nesnesini doğrudan yeniden fırlatır', () => {
  const spawnError = new Error('spawn docker ENOENT')
  spawnSync.mockReturnValue({ error: spawnError, status: null, stdout: '', stderr: '' })

  expect(() => docker(['info'])).toThrow(spawnError)
})

it('sıfır olmayan çıkışta stderr, fallbackError ve stdout önceliğini korur', () => {
  spawnSync.mockReturnValue({ status: 1, stdout: 'stdout ayrıntısı', stderr: 'stderr hatası' })
  expect(() => docker(['run'], { fallbackError: 'Yerel RPC işlemi başarısız.' })).toThrow('stderr hatası')

  spawnSync.mockReturnValue({ status: 1, stdout: 'stdout ayrıntısı', stderr: '' })
  expect(() => docker(['run'])).toThrow('stdout ayrıntısı')

  spawnSync.mockReturnValue({ status: 1, stdout: 'stdout ayrıntısı', stderr: '' })
  expect(() => docker(['run'], { fallbackError: 'Yerel RPC işlemi başarısız.' })).toThrow('Yerel RPC işlemi başarısız.')
})
