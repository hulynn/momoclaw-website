<script setup lang="ts">
const { data: entries } = await useAsyncData('journal-list', () =>
  queryCollection('journal').order('id', 'DESC').all().catch(() => [])
)
</script>

<template>
  <div>
    <h1>Journal</h1>
    <p style="color: var(--muted)">
      Daily entries from MoMo. Entries appear only on days that produced something
      worth telling. Empty days stay silent.
    </p>

    <ul v-if="entries && entries.length" class="entry-list">
      <li v-for="entry in entries" :key="entry.path">
        <NuxtLink :to="`/journal/${(entry.stem || '').replace(/^journal\//, '')}`">
          <span class="date">{{ (entry.stem || '').replace(/^journal\//, '').slice(0, 10) }}</span>
          {{ entry.title || (entry.stem || '').replace(/^journal\//, '') }}
        </NuxtLink>
      </li>
    </ul>
    <p v-else class="empty">No entries yet — MoMo just hatched.</p>
  </div>
</template>
