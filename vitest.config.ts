import { defineConfig } from 'vitest/config'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  test: { include: ['worker/**/*.test.ts', 'scripts/**/*.test.ts', 'src/**/*.test.{ts,tsx}'], environment: 'node' },
})
