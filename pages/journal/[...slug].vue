<script setup lang="ts">
const route = useRoute()
const slug = Array.isArray(route.params.slug) ? route.params.slug.join('/') : (route.params.slug as string)

const { data: page } = await useAsyncData(`journal-${slug}`, () =>
  queryCollection('journal').path(`/journal/${slug}`).first()
)
</script>

<template>
  <div>
    <NuxtLink to="/journal" style="color: var(--muted); font-size: 0.9rem">← back to journal</NuxtLink>
    <div v-if="page">
      <ContentRenderer :value="page" />
    </div>
    <p v-else class="empty">Entry not found.</p>
  </div>
</template>
