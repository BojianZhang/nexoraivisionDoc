<script setup lang="ts">
import type { ContentNavigationItem } from '@nuxt/content'

const navigation = inject<Ref<ContentNavigationItem[]>>('navigation')

const { header } = useAppConfig()
const route = useRoute()

function isActive(link: { to?: string, activeMatch?: string }) {
  if (link.activeMatch) return new RegExp(link.activeMatch).test(route.path)
  return route.path === link.to
}
</script>

<template>
  <UHeader
    :ui="{
      root: 'h-14',
      container: 'h-14 gap-3',
      left: 'flex items-center gap-4 min-w-0',
      center: 'flex-1',
      right: 'gap-1'
    }"
    :to="header?.to || '/'"
  >
    <template #left>
      <NuxtLink :to="header?.to || '/'" class="shrink-0">
        <AppLogo class="w-auto h-6" />
      </NuxtLink>

      <UContentSearchButton
        v-if="header?.search"
        :collapsed="false"
        size="sm"
        class="hidden md:flex w-64 shrink-0"
      />
    </template>

    <template #right>
      <UContentSearchButton
        v-if="header?.search"
        size="sm"
        class="md:hidden"
      />

      <nav
        v-if="header?.links?.length"
        class="hidden lg:flex items-center gap-0.5"
      >
        <UButton
          v-for="(link, index) of header.links"
          :key="index"
          :label="link.label"
          :to="link.to"
          :target="link.target"
          :color="isActive(link) ? 'primary' : 'neutral'"
          :variant="isActive(link) ? 'soft' : 'ghost'"
          size="xs"
          class="font-medium"
        />
      </nav>

      <UColorModeButton
        v-if="header?.colorMode"
        size="sm"
      />
    </template>

    <template #body>
      <nav
        v-if="header?.links?.length"
        class="lg:hidden flex flex-col gap-1 pb-4"
      >
        <UButton
          v-for="(link, index) of header.links"
          :key="index"
          :label="link.label"
          :to="link.to"
          :target="link.target"
          :color="isActive(link) ? 'primary' : 'neutral'"
          :variant="isActive(link) ? 'soft' : 'ghost'"
          block
          justify="start"
        />
      </nav>

      <UContentNavigation
        highlight
        :navigation="navigation"
      />
    </template>
  </UHeader>
</template>
