<script setup lang="ts">
import { Button } from 'frappe-ui';

defineProps({
  product: {
    type: Object,
    required: true,
  },
});

defineEmits(['click', 'add-to-cart']);
</script>

<template>
  <div @click="$emit('click', product)"
    class="bg-white rounded-xl border border-gray-200 overflow-hidden shadow-sm hover:shadow-md transition flex flex-col h-full cursor-pointer group">
    <div
      class="bg-white rounded-xl border border-gray-200 overflow-hidden shadow-sm hover:shadow-md transition flex flex-col h-full">

      <div class="relative p-3 pt-8 flex-1 flex flex-col items-center justify-center bg-white">
        <div
          class="absolute top-2 left-2 flex items-center gap-1 bg-gray-100 border border-gray-200 px-1.5 py-0.5 rounded text-[11px] font-medium text-gray-700">
          <span>{{ product.flag }}</span>
          <span>{{ product.origin }}</span>
        </div>

        <div class="absolute top-0 right-0 bg-red-600 text-white text-xs font-bold px-2 py-1 rounded-bl-lg">
          -{{ product.discount }}%
        </div>

        <img :src="product.image" :alt="product.name"
          class="h-32 w-auto object-contain my-2 hover:scale-105 transition duration-300" />
      </div>

      <div
        class="bg-gradient-to-r from-blue-800 via-blue-600 to-blue-800 py-1 px-2 text-center relative overflow-hidden">
        <span
          class="inline-block bg-gradient-to-r from-yellow-300 to-amber-500 text-red-700 font-black italic text-[11px] px-2.5 py-0.5 rounded-full shadow uppercase tracking-tight">
          FLASHSALE DEAL CỰC HOT
        </span>
      </div>

      <div class="p-3 flex flex-col justify-between flex-1 bg-white">
        <h3 class="text-xs md:text-sm font-medium text-gray-800 line-clamp-2 mb-2 min-h-[36px]" :title="product.name">
          {{ product.name }}
        </h3>

        <div>
          <div class="text-blue-600 font-bold text-sm md:text-base">
            {{ product.salePrice }} <span class="text-xs font-normal text-gray-500">/ {{ product.unit
            }}</span>
          </div>
          <div class="text-gray-400 text-xs line-through mt-0.5">
            {{ product.originalPrice }}
          </div>
        </div>

        <div class="mt-3 bg-red-100 rounded-full h-5 relative flex items-center justify-center overflow-hidden">
          <div class="absolute left-0 top-0 bottom-0 bg-gradient-to-r from-red-500 to-orange-500 rounded-full"
            :style="{ width: product.soldPercent + '%' }"></div>
          <div class="relative z-10 flex items-center gap-1 text-[11px] font-bold text-red-700"
            :class="{ 'text-white': product.soldPercent > 50 }">
            <Flame class="w-3.5 h-3.5 fill-orange-500 text-yellow-300" />
            <span>Ưu đãi cực sốc</span>
          </div>
        </div>

        <Button variant="solid" theme="blue" size="md"
          class="w-full mt-3 !rounded-full !bg-blue-600 hover:!bg-blue-700 !text-white font-semibold shadow-sm transition-all active:scale-[0.98]"
          @click.stop="$emit('add-to-cart', product)">
          Chọn mua
        </Button>
      </div>

    </div>
  </div>
</template>
