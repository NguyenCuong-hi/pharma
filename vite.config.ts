import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import path from 'path'
import Icons from 'unplugin-icons/vite'

export default defineConfig({
  plugins: [
    vue(),
    Icons({
      compiler: 'vue3',
    }),
  ],
  server: {
    port: 8080,
    proxy: {
      '^/(app|login|api|assets|files|private)': {
        target: 'http://localhost:8000',
        ws: true,
        changeOrigin: true,
        secure: false,
        router: function (req) {
          const site_name = req.headers.host.split(':')[0]
          return `http://${site_name}:8000`
        },
      },
    },
  },
  resolve: {
    alias: {
      '@': path.resolve(__dirname, 'src'),
    },
  },
  build: {
    outDir: `../${path.basename(path.resolve('..'))}/public/frontend`,
    emptyOutDir: true,
    target: 'es2015',
  },
   optimizeDeps: {
    exclude: ['frappe-ui'],
    include: [
      'feather-icons',
      'engine.io-client',
      'socket.io-client',
      'debug',
      'lowlight',
      'highlight.js',
      'highlight.js/lib/core',
      'interactjs',
      'dayjs',
    ],
  },

})
