import { defineConfig } from 'vite'

// https://vite.dev/config/
// CashFlow Coach is a single self-contained index.html; Vite just bundles/copies it to /dist.
export default defineConfig({
  server: { port: 5173, open: true },
})
