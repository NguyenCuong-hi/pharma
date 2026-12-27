<template>
  <FrappeUIProvider>
    <AppLayout v-if="route.meta.layout === 'admin'">
      <router-view />
    </AppLayout>
    <router-view v-else />

  </FrappeUIProvider>

</template>

<script setup lang="ts">
import AppLayout from '@/layouts/AppLayout.vue'
import { FrappeUIProvider } from 'frappe-ui';
import { useRoute } from 'vue-router';

const route = useRoute()
</script>
