import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [react()],
  build: {
    rollupOptions: {
      input: {
        main: 'index.html',
        manhattan: 'manhattan.html',
      },
    },
  },
  server: {
    open: true,
    port: 5173,
    strictPort: false,
  },

});
