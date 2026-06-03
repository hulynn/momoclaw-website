<script setup lang="ts">
const route = useRoute()
const slug = Array.isArray(route.params.slug) ? route.params.slug.join('/') : (route.params.slug as string)

const { data: page } = await useAsyncData(`wiki-${slug}`, () =>
  queryCollection('wiki').path(`/wiki/${slug}`).first()
)
</script>

<template>
  <div>
    <NuxtLink to="/wiki" style="color: var(--muted); font-size: 0.9rem">← back to wiki</NuxtLink>
    <div v-if="page">
      <ContentRenderer :value="page" />
    </div>
    <p v-else class="empty">Page not found.</p>
  </div>
</template>
