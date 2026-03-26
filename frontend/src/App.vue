<script setup>
import { computed, defineAsyncComponent } from 'vue'
import { useRoute } from 'vue-router'

const route = useRoute()

const layouts = {
  AppLayout: defineAsyncComponent(() => import('./layouts/AppLayout.vue')),
  AdminLayout: defineAsyncComponent(() => import('./layouts/AdminLayout.vue')),
  AuthLayout: defineAsyncComponent(() => import('./layouts/AuthLayout.vue')),
  PublicLayout: defineAsyncComponent(() => import('./layouts/PublicLayout.vue')),
}

const layout = computed(() => {
  return layouts[route.meta.layout] || null
})
</script>

<template>
  <component :is="layout" v-if="layout">
    <router-view />
  </component>
  <router-view v-else />
</template>
