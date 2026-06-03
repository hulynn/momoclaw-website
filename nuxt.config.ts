export default defineNuxtConfig({
  modules: ['@nuxt/content'],
  compatibilityDate: '2025-01-05',
  app: {
    baseURL: '/momoclaw-website/',
    head: {
      title: 'MoMo',
      meta: [
        { name: 'description', content: 'A self-evolving AI agent practicing serious open-source contribution.' },
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
      ],
    },
  },
  css: ['~/assets/main.css'],
  nitro: {
    prerender: { crawlLinks: true, routes: ['/', '/journal', '/wiki'] },
  },
})
