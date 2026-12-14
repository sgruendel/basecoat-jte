import { fileURLToPath } from 'node:url';
import { resolve } from 'node:path';
import { defineConfig } from 'vite';
import tailwindcss from '@tailwindcss/vite';

const projectDir = fileURLToPath(new URL('.', import.meta.url));
const demoDir = resolve(projectDir, 'demo');
const resourcesDir = resolve(demoDir, 'src/main/resources');
const templatesDir = resolve(demoDir, 'src/main/jte');

export default defineConfig({
    root: resourcesDir,
    publicDir: false,
    cacheDir: resolve(projectDir, 'node_modules/.vite'),
    appType: 'custom',
    plugins: [
        tailwindcss(),
        {
            name: 'jte-reload',
            configureServer(server) {
                server.watcher.add(templatesDir);
            },
            handleHotUpdate({ file, server }) {
                if (file.endsWith('.jte')) {
                    server.ws.send({ type: 'full-reload', path: '*' });
                    return [];
                }
            },
        },
    ],
    server: {
        port: 8081,
        strictPort: true,
        proxy: {
            // Vite handles source modules and its client; Spring Boot handles pages and endpoints.
            '^/(?!@|js/|css/|static/js/|node_modules/)': {
                target: 'http://localhost:8080',
                headers: { 'X-Devserver': '1' },
            },
        },
    },
    build: {
        outDir: resolve(demoDir, 'target/classes/static'),
        // Maven also copies static resources here; retain those files.
        emptyOutDir: false,
        rolldownOptions: {
            input: {
                bundle: resolve(resourcesDir, 'js/app.js'),
                app: resolve(resourcesDir, 'css/app.css'),
                'kitchen-sink': resolve(resourcesDir, 'js/kitchen-sink.js'),
                'admin-dashboard': resolve(resourcesDir, 'js/admin-dashboard.js'),
                ...Object.fromEntries(
                    ['nova', 'vega', 'maia', 'lyra', 'mira', 'luma', 'sera', 'rhea'].map((style) => [
                        style,
                        resolve(resourcesDir, 'css/styles', style + '.css'),
                    ]),
                ),
            },
            output: {
                entryFileNames: 'js/[name].js',
                chunkFileNames: 'js/[name]-[hash].js',
                assetFileNames: (asset) => {
                    if (asset.names.includes('app.css')) return 'css/bundle.css';
                    return asset.names.some((name) => name.endsWith('.css'))
                        ? 'css/[name].css'
                        : 'assets/[name]-[hash][extname]';
                },
            },
        },
    },
});
