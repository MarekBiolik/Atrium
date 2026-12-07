import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

export default defineConfig({
  plugins: [react()],
  resolve: {
    dedupe: ['react', 'react-dom', '@supabase/supabase-js'],
  },
  optimizeDeps: {
    // Prebundle room + Recharts so lodash CJS interop works under Vite.
    include: ['@budget-manager/room', '@budget-manager/ui', 'recharts', 'xlsx', 'lucide-react'],
  },
})