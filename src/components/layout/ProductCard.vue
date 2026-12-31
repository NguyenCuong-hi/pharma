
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
  <div
    @click="$emit('click', product)"
    class="bg-white rounded-xl border border-gray-200 overflow-hidden shadow-sm hover:shadow-md transition flex flex-col h-full cursor-pointer group"
  >
    <!-- Hình ảnh & Badges -->
    <div class="relative p-3 pt-8 flex-1 flex flex-col items-center justify-center bg-white">
      <div
        v-if="product?.meta?.origin"
        class="absolute top-2 left-2 flex items-center gap-1 bg-gray-100 border border-gray-200 px-1.5 py-0.5 rounded text-[11px] font-medium text-gray-700"
      >
        <span v-if="product?.meta?.flag">{{ product?.meta?.flag }}</span>
        <span>{{ product?.meta?.origin }}</span>
      </div>

      <div
        v-if="product?.meta?.discount"
        class="absolute top-0 right-0 bg-red-600 text-white text-xs font-bold px-2 py-1 rounded-bl-lg"
      >
        -{{ product?.meta?.discount }}%
      </div>

      <img
        :src="product?.meta?.images[0]"
        :alt="product?.meta?.name"
        class="h-32 w-auto object-contain my-2 group-hover:scale-105 transition duration-300"
      />
    </div>

    <!-- Thông tin sản phẩm -->
    <div class="p-3 flex flex-col justify-between flex-1 bg-white">
      <h3
        class="text-xs md:text-sm font-medium text-gray-800 line-clamp-2 mb-2 min-h-[36px] group-hover:text-blue-600 transition-colors"
        :title="product?.postTitle"
      >
        {{ product?.postTitle }}
      </h3>

      <div>
        <div class="text-blue-600 font-bold text-sm md:text-base">
          {{ product?.meta?.salePrice }}
          <span v-if="product?.meta?.unit" class="text-xs font-normal text-gray-500">
            / {{ product?.meta?.unit }}
          </span>
        </div>
        <div v-if="product?.meta?.originalPrice" class="text-gray-400 text-xs line-through mt-0.5">
          {{ product?.meta?.originalPrice }}
        </div>
      </div>

      <Button
        variant="solid"
        theme="blue"
        size="md"
        class="w-full mt-3 !rounded-full !bg-blue-600 hover:!bg-blue-700 !text-white font-semibold shadow-sm transition-all active:scale-[0.98]"
        @click.stop="$emit('add-to-cart', product)"
      >
        Chọn mua
      </Button>
    </div>
  </div>
</template>


