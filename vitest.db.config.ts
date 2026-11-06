import { defineConfig } from 'vitest/config'

export default defineConfig({
  test: { include: ['tests/database/**/*.test.ts', 'tests/beta/**/*.test.ts'], environment: 'node',
    fileParallelism: false, hookTimeout: 120_000, testTimeout: 30_000 },
})
