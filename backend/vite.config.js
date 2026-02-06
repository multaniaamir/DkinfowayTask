import { defineConfig } from 'vite';
import laravel from 'laravel-vite-plugin';
import vue from '@vitejs/plugin-vue';

export default defineConfig({
    plugins: [
        laravel({
            input: [
                'resources/css/app.css',
                'resources/js/app.js',
            ],
            refresh: true,
        }),
        vue(),
    ],
    resolve: {
        alias: {
            '@': '/resources/js',
        },
    },
    optimizeDeps: {
        // Prevent Vite from trying to pre-bundle AG Grid (common fix for complex libs)
        exclude: ['ag-grid-community', 'ag-grid-vue3', 'ag-grid-enterprise'],
    },
});