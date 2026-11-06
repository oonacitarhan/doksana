import { it, expect } from 'vitest'
import app from './index'
it('API yanıtı önbelleğe alınmaz, çerçevelenemez ve HTTPS dışında HSTS üretmez', async () => {
  const response = await app.request('https://doksana.example/api/health')
  expect(response.headers.get('Content-Security-Policy')).toContain("default-src 'none'")
  expect(response.headers.get('X-Frame-Options')).toBe('DENY')
  expect(response.headers.get('Strict-Transport-Security')).toContain('max-age=31536000')
  expect(response.headers.get('Cache-Control')).toBe('no-store')
  expect((await app.request('http://127.0.0.1/api/health')).headers.has('Strict-Transport-Security')).toBe(false)
})
