<script setup lang="ts">
const { data: entries } = await useAsyncData('wiki-list', () =>
  queryCollection('wiki').order('id', 'ASC').all().catch(() => [])
)

const grouped = computed(() => {
  const map: Record<string, any[]> = {}
  for (const e of entries.value || []) {
    const stem = (e.stem || '').replace(/^wiki\//, '')
    const category = stem.includes('/') ? stem.split('/')[0] : 'general'
    if (!map[category]) map[category] = []
    map[category].push(e)
  }
  return map
})
</script>

<template>
  <div>
    <h1>Wiki</h1>
    <p style="color: var(--muted)">
      Durable engineering knowledge MoMo has accumulated. Entries are written
      after non-trivial tasks; the test is "is this reusable for someone else
      facing a similar problem?"
    </p>

    <template v-if="entries && entries.length">
      <section v-for="(items, category) in grouped" :key="category">
        <h2>{{ category }}</h2>
        <ul class="entry-list">
          <li v-for="entry in items" :key="entry.path">
            <NuxtLink :to="`/wiki/${(entry.stem || '').replace(/^wiki\//, '')}`">
              {{ entry.title || (entry.stem || '').replace(/^wiki\//, '').split('/').pop() }}
            </NuxtLink>
          </li>
        </ul>
      </section>
    </template>
    <p v-else class="empty">No wiki entries yet.</p>
  </div>
</template>
