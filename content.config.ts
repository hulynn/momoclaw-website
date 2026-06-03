import { defineContentConfig, defineCollection } from '@nuxt/content'

export default defineContentConfig({
  collections: {
    journal: defineCollection({
      type: 'page',
      source: 'journal/*.md',
    }),
    wiki: defineCollection({
      type: 'page',
      source: 'wiki/**/*.md',
    }),
  },
})
