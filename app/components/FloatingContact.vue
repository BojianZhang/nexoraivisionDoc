<script setup lang="ts">
const open = ref(false)
</script>

<template>
  <div class="fixed bottom-5 right-5 z-50 flex flex-col items-end gap-3">
    <Transition
      enter-active-class="transition duration-200 ease-out"
      enter-from-class="opacity-0 translate-y-2"
      enter-to-class="opacity-100 translate-y-0"
      leave-active-class="transition duration-150 ease-in"
      leave-from-class="opacity-100 translate-y-0"
      leave-to-class="opacity-0 translate-y-2"
    >
      <div
        v-if="open"
        class="w-80 rounded-xl bg-default border border-default shadow-xl shadow-black/20 p-4"
      >
        <div class="flex items-center justify-between mb-3">
          <span class="text-sm font-semibold text-highlighted">联系客服</span>
          <UButton
            icon="i-lucide-x"
            color="neutral"
            variant="ghost"
            size="xs"
            @click="open = false"
          />
        </div>

        <ul class="space-y-2.5 text-sm">
          <li class="flex items-center gap-2 text-muted">
            <UIcon name="i-lucide-mail" class="size-4 text-primary shrink-0" />
            <a
              href="mailto:zijiantty@gmail.com"
              class="hover:text-primary transition-colors"
            >zijiantty@gmail.com</a>
          </li>
          <li class="flex items-center gap-2 text-muted">
            <UIcon name="i-simple-icons-wechat" class="size-4 text-primary shrink-0" />
            <span>客服微信：<span class="font-medium text-default">Barrows</span> / <span class="font-medium text-default">奕剑</span></span>
          </li>
          <li class="flex items-center gap-2 text-muted">
            <UIcon name="i-simple-icons-telegram" class="size-4 text-primary shrink-0" />
            <a
              href="https://t.me/ZIJIANTTY"
              target="_blank"
              rel="noopener"
              class="hover:text-primary transition-colors"
            >Telegram: @ZIJIANTTY</a>
          </li>
        </ul>

        <NuxtLink
          to="/contact"
          class="mt-3 block text-center text-xs text-primary hover:underline"
          @click="open = false"
        >
          查看完整联系方式（含二维码）→
        </NuxtLink>
      </div>
    </Transition>

    <button
      type="button"
      class="size-12 rounded-full bg-primary text-inverted shadow-lg shadow-primary/40 flex items-center justify-center hover:scale-105 transition-transform"
      :aria-label="open ? '关闭客服面板' : '咨询客服'"
      @click="open = !open"
    >
      <UIcon
        :name="open ? 'i-lucide-x' : 'i-lucide-message-circle'"
        class="size-5"
      />
    </button>
  </div>
</template>
