<template>
    <!-- Bottom Sticky Purchase Bar -->
    <div class="max-w-5xl mx-auto mt-12 sticky bottom-4 z-40">
      <div class="bg-white rounded-2xl shadow-[0_8px_30px_rgb(0,0,0,0.08)] border border-gray-100 px-5 py-3.5 flex flex-wrap items-center justify-between gap-4">
        
        <!-- Product Thumbnail & Title -->
        <div class="flex items-center gap-3 min-w-[200px]">
          <img
            src="https://placeholder.com"
            alt="Multi Vitas"
            class="w-12 h-12 object-contain rounded-lg border border-gray-100 p-1"
          />
          <div class="text-sm font-semibold text-[#0f172a] leading-snug max-w-[180px] line-clamp-2">
            Viên uống bổ sung vitamin và khoáng...
          </div>
        </div>

        <!-- Price & Unit Selector -->
        <div class="flex items-center gap-4">
          <span class="text-lg font-bold text-[#1d4ed8]">
            {{ formatCurrency(unitPrice * quantity) }}
          </span>

          <div class="relative">
            <select
              v-model="selectedUnit"
              class="appearance-none bg-white border border-gray-300 rounded-full pl-4 pr-9 py-1.5 text-sm font-medium text-[#334155] focus:outline-none focus:border-[#1d4ed8] cursor-pointer"
            >
              <option value="Hộp">Hộp</option>
              <option value="Vỉ">Vỉ</option>
            </select>
            <svg
              class="w-4 h-4 text-gray-500 absolute right-3 top-1/2 -translate-y-1/2 pointer-events-none"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
            </svg>
          </div>
        </div>

        <!-- Quantity Stepper -->
        <div class="flex items-center border border-gray-300 rounded-full overflow-hidden">
          <button
            @click="decreaseQty"
            :disabled="quantity <= 1"
            class="px-3.5 py-1.5 text-gray-600 hover:bg-gray-100 disabled:opacity-40 transition-colors"
          >
            −
          </button>
          <span class="px-3 py-1.5 text-sm font-semibold text-[#0f172a] border-x border-gray-200 min-w-[36px] text-center">
            {{ quantity }}
          </span>
          <button
            @click="increaseQty"
            class="px-3.5 py-1.5 text-gray-600 hover:bg-gray-100 transition-colors"
          >
            +
          </button>
        </div>

        <!-- Action Buttons -->
        <div class="flex items-center gap-3">
          <button
            @click="handleBuy"
            class="bg-[#1d4ed8] hover:bg-[#1e40af] text-white font-semibold text-sm px-7 py-2.5 rounded-full transition-colors shadow-sm"
          >
            Chọn mua
          </button>
          <button
            @click="handleFindStore"
            class="bg-[#eff6ff] hover:bg-[#dbeafe] text-[#1d4ed8] font-semibold text-sm px-6 py-2.5 rounded-full transition-colors"
          >
            Tìm nhà thuốc
          </button>
        </div>

      </div>
    </div>

</template>

<script setup>
import { ref } from 'vue';


const unitPrice = 371000;
const selectedUnit = ref('Hộp');
const quantity = ref(1);

const decreaseQty = () => {
  if (quantity.value > 1) quantity.value--;
};

const increaseQty = () => {
  quantity.value++;
};

const formatCurrency = (val) => {
  return val.toLocaleString('vi-VN') + 'đ';
};

const handleBuy = () => {
  alert(`Đã thêm ${quantity.value} ${selectedUnit.value} vào giỏ hàng!`);
};

defineEmits(['click', 'add-to-cart'])
</script>