<template>
  <AppLayout v-if="route.meta.layout === 'admin'">
    <router-view />
  </AppLayout>
  <router-view v-else />
</template>

<script setup>
import AppLayout from '@/layouts/AppLayout.vue'
import { useRoute } from 'vue-router';

const route = useRoute()
</script>
