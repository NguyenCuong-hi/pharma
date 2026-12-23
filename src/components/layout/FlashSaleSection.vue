<template>
  <div class="max-w-7xl mx-auto p-4 font-sans">
    <div class="flex justify-end mb-2">
      <a href="#"
        class="bg-blue-400/80 hover:bg-blue-500 text-white text-xs font-medium px-3 py-1 rounded-full flex items-center gap-1 transition">
        Xem thể lệ
        <ChevronRight class="w-3.5 h-3.5" />
      </a>
    </div>

    <div
      class="rounded-2xl overflow-hidden shadow-xl border-2 border-blue-600 bg-gradient-to-b from-blue-600 via-blue-700 to-blue-800">

      <div
        class="relative p-4 md:px-8 md:py-5 flex flex-col md:flex-row items-center justify-between gap-4 bg-[radial-gradient(ellipse_at_top,_var(--tw-gradient-stops))] from-blue-500 via-blue-700 to-blue-900">
        <div class="flex items-center gap-4">
          <div
            class="bg-yellow-400 text-blue-900 px-3 py-1.5 rounded-xl font-black transform -rotate-3 shadow-md border-2 border-white text-center leading-tight">
            <span class="text-2xl md:text-3xl block text-red-600 drop-shadow">39 <span
                class="text-lg">triệu</span></span>
            <span class="text-[10px] uppercase tracking-wider bg-blue-900 text-white px-1.5 py-0.5 rounded">Lời cảm
              ơn</span>
          </div>

          <h2
            class="text-2xl md:text-4xl font-black text-white tracking-wide uppercase drop-shadow-[0_2px_4px_rgba(0,0,0,0.4)] text-center md:text-left">
            FLASH SALE GIÁ TỐT
          </h2>
        </div>

        <button
          class="bg-gradient-to-r from-red-600 to-rose-500 hover:from-red-500 hover:to-rose-400 text-white font-bold italic text-lg md:text-xl px-6 py-2 rounded-xl border-2 border-red-300 shadow-lg transform hover:scale-105 transition">
          Xem Ngay
        </button>
      </div>

      <div class="bg-white rounded-t-2xl overflow-hidden">

        <div class="grid grid-cols-3 border-b border-gray-200 bg-gray-50">
          <button v-for="(slot, index) in timeSlots" :key="index" @click="activeSlot = index"
            class="py-3 px-2 text-center transition relative cursor-pointer"
            :class="activeSlot === index ? 'bg-white text-red-600 font-bold' : 'text-gray-600 hover:bg-gray-100'">
            <div class="text-xs md:text-sm font-bold">{{ slot.time }}</div>
            <div class="text-[11px] md:text-xs mt-0.5" :class="activeSlot === index ? 'text-red-500' : 'text-gray-400'">
              {{ slot.status }}
            </div>
            <div v-if="activeSlot === index" class="absolute bottom-0 left-0 right-0 h-1 bg-red-600"></div>
          </button>
        </div>

        <div class="bg-blue-50/70 p-4 md:p-6">

          <div class="flex items-center gap-2.5 mb-5">
            <span class="text-gray-700 font-semibold text-sm md:text-base">Bắt đầu sau</span>
            <div class="flex items-center gap-1.5 font-bold text-white text-sm md:text-base">
              <span class="bg-red-600 px-2.5 py-1 rounded-md shadow-sm">{{ formatTime(countdown.hours) }}</span>
              <span class="text-red-600 font-black">:</span>
              <span class="bg-red-600 px-2.5 py-1 rounded-md shadow-sm">{{ formatTime(countdown.minutes) }}</span>
              <span class="text-red-600 font-black">:</span>
              <span class="bg-red-600 px-2.5 py-1 rounded-md shadow-sm">{{ formatTime(countdown.seconds) }}</span>
            </div>
          </div>

          <div class="relative group">
            <Swiper :modules="[Navigation]" :slides-per-view="2" :space-between="12" :navigation="swiperNavigation" :breakpoints="{
                640: { slidesPerView: 3, spaceBetween: 16 },
                768: { slidesPerView: 4, spaceBetween: 16 },
                1024: { slidesPerView: 6, spaceBetween: 16 },
              }" class="pb-2">
              <SwiperSlide v-for="product in products" :key="product.id">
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
                    <h3 class="text-xs md:text-sm font-medium text-gray-800 line-clamp-2 mb-2 min-h-[36px]"
                      :title="product.name">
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

                    <div
                      class="mt-3 bg-red-100 rounded-full h-5 relative flex items-center justify-center overflow-hidden">
                      <div
                        class="absolute left-0 top-0 bottom-0 bg-gradient-to-r from-red-500 to-orange-500 rounded-full"
                        :style="{ width: product.soldPercent + '%' }"></div>
                      <div class="relative z-10 flex items-center gap-1 text-[11px] font-bold text-red-700"
                        :class="{ 'text-white': product.soldPercent > 50 }">
                        <Flame class="w-3.5 h-3.5 fill-orange-500 text-yellow-300" />
                        <span>Ưu đãi cực sốc</span>
                      </div>
                    </div>
                  </div>

                </div>
              </SwiperSlide>
            </Swiper>

            <button
              class="custom-prev-btn absolute -left-3 top-1/2 -translate-y-1/2 z-20 w-9 h-9 bg-white rounded-full shadow-md border border-gray-200 flex items-center justify-center text-gray-700 hover:bg-blue-600 hover:text-white transition disabled:opacity-0">
              <ChevronLeft class="w-5 h-5" />
            </button>
            <button
              class="custom-next-btn absolute -right-3 top-1/2 -translate-y-1/2 z-20 w-9 h-9 bg-white rounded-full shadow-md border border-gray-200 flex items-center justify-center text-gray-700 hover:bg-blue-600 hover:text-white transition disabled:opacity-0">
              <ChevronRight class="w-5 h-5" />
            </button>
          </div>

        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { Swiper, SwiperSlide } from 'swiper/vue';
import { Navigation } from 'swiper/modules';
import { Flame, ChevronRight, ChevronLeft } from 'lucide-vue-next';

// Import CSS bắt buộc của Swiper
import 'swiper/css';
import 'swiper/css/navigation';

// 1. Dữ liệu Khung giờ Flash Sale
const activeSlot = ref(0);
const timeSlots = ref([
  { time: '08:00 - 22:00, 15/12', status: 'Sắp diễn ra' },
  { time: '08:00 - 22:00, 16/12', status: 'Sắp diễn ra' },
  { time: '08:00 - 22:00, 17/12', status: 'Sắp diễn ra' },
]);

// 2. Logic Đồng hồ đếm ngược (09 : 39 : 34)
const countdown = ref({
  hours: 9,
  minutes: 39,
  seconds: 34
});

const swiperNavigation: any = {
  nextEl: '.custom-next-btn',
  prevEl: '.custom-prev-btn',
};

let timer: ReturnType<typeof setInterval> | null = null;

const formatTime = (val) => String(val).padStart(2, '0');

onMounted(() => {
  timer = setInterval(() => {
    if (countdown.value.seconds > 0) {
      countdown.value.seconds--;
    } else if (countdown.value.minutes > 0) {
      countdown.value.minutes--;
      countdown.value.seconds = 59;
    } else if (countdown.value.hours > 0) {
      countdown.value.hours--;
      countdown.value.minutes = 59;
      countdown.value.seconds = 59;
    } else {
      clearInterval(timer);
    }
  }, 1000);
});

onUnmounted(() => {
  if (timer) clearInterval(timer);
});

// 3. Dữ liệu Sản phẩm mẫu giống trong ảnh
const products = ref([
  {
    id: 1,
    origin: 'Hàn Quốc',
    flag: '🇰🇷',
    discount: 'xx',
    image: 'https://placehold.co',
    name: 'Nước tẩy trang Banobagi Derma Radiance Pore làm sạch sâu...',
    salePrice: 'xxx.750đ',
    unit: 'Chai',
    originalPrice: '225.000đ',
    soldPercent: 35
  },
  {
    id: 2,
    origin: 'Pháp',
    flag: '🇫🇷',
    discount: 'xx',
    image: 'https://placehold.co',
    name: "Dầu xả L'Oreal Full Resist Detangling Conditioner giúp giảm gãy rụng...",
    salePrice: 'xxx.750đ',
    unit: 'Chai',
    originalPrice: '289.000đ',
    soldPercent: 45
  },
  {
    id: 3,
    origin: 'Hàn Quốc',
    flag: '🇰🇷',
    discount: 'xx',
    image: 'https://placehold.co',
    name: 'Nước tẩy trang Banobagi derma hydra calming làm sạch, cấp ẩm...',
    salePrice: 'xxx.750đ',
    unit: 'Chai',
    originalPrice: '225.000đ',
    soldPercent: 30
  },
  {
    id: 4,
    origin: 'Pháp',
    flag: '🇫🇷',
    discount: 'xx',
    image: 'placehold.co',
    name: "Dầu gội L'oreal full resist purifying giảm gãy rụng tóc giúp tóc chắc khỏe...",
    salePrice: 'xxx.750đ',
    unit: 'Chai',
    originalPrice: '289.000đ',
    soldPercent: 40
  },
  {
    id: 5,
    origin: 'Hàn Quốc',
    flag: '🇰🇷',
    discount: 'xx',
    image: 'placehold.co',
    name: 'Mặt nạ Ariul 7Days Lotus N giúp dưỡng sáng, cho da mịn màng...',
    salePrice: 'xx.x50đ',
    unit: 'Miếng',
    originalPrice: '27.000đ',
    soldPercent: 60
  },
  {
    id: 6,
    origin: 'Đức',
    flag: '🇩🇪',
    discount: 'xx',
    image: 'placehold.co',
    name: 'Son dưỡng ẩm Nivea Original giúp dưỡng ẩm sâu, làm mềm môi...',
    salePrice: 'xx.x80đ',
    unit: 'Cây',
    originalPrice: '76.000đ',
    soldPercent: 25
  },
  {
    id: 7,
    origin: 'Pháp',
    flag: '🇫🇷',
    discount: '25',
    image: 'placehold.co',
    name: 'Nước tẩy trang Bioderma Sensibio H2O dành cho da nhạy cảm...',
    salePrice: '395.000đ',
    unit: 'Chai',
    originalPrice: '525.000đ',
    soldPercent: 80
  }
]);
</script>