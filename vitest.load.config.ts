import { defineConfig } from 'vitest/config'
export default defineConfig({
  test: { include:['tests/load/**/*.test.ts'], environment:'node',fileParallelism:false,hookTimeout:120000,testTimeout:180000 },
})
