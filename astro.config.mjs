import { defineConfig } from 'astro/config';

// Vercel sets this at build time; it gives share previews an absolute image URL.
const host = process.env.VERCEL_PROJECT_PRODUCTION_URL;

export default defineConfig({
  site: host ? `https://${host}` : 'http://localhost:4321',
});
