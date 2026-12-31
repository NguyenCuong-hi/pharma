<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { Swiper, SwiperSlide } from 'swiper/vue';
import { Navigation } from 'swiper/modules';
import { Flame, ChevronRight, ChevronLeft } from 'lucide-vue-next';

import { SwiperOptions } from 'swiper/types';
interface PostData {
  id?: number | null;
  postId?: number;
  postTitle?: string,
  postName?: string,
  postAuthor?: string,
  postDate?: string,
  postExcerpt?: string,
  postContent?: string,
  image?: string,
  meta?: MetaData
}

interface MetaData {
  id?: number | null;
  sku?: string ,
  origin?: string,
  flag?: string,
  brand?: string,
  rating?: string,
  reviewCount?: string,
  commentCount?: string,
  salePrice?: string,
  originalPrice?: string,
  unit?: string,
  images?: string[],
  officialName?: string,
  registrationNumber?: string,
  ingredients?: string
}

// Import CSS bắt buộc của Swiper
import 'swiper/css';
import 'swiper/css/navigation';
import ProductCard from './ProductCard.vue';
import { useRouter } from 'vue-router';
const router = useRouter();

// 1. Dữ liệu Khung giờ Flash Sale
const activeSlot = ref(0);
const timeSlots = ref([
  { time: '08:00 - 22:00, 15/12', status: 'Sắp diễn ra' },
  { time: '08:00 - 22:00, 16/12', status: 'Sắp diễn ra' },
  { time: '08:00 - 22:00, 17/12', status: 'Sắp diễn ra' },
]);


const swiperOptions: SwiperOptions = {
  modules: [Navigation],
  slidesPerView: 2,
  spaceBetween: 12,
  navigation: {
    nextEl: '.custom-next-btn',
    prevEl: '.custom-prev-btn',
  },
  breakpoints: {
    640: { slidesPerView: 3, spaceBetween: 16 },
    768: { slidesPerView: 4, spaceBetween: 16 },
    1024: { slidesPerView: 6, spaceBetween: 16 },
  },
};
// 2. Logic Đồng hồ đếm ngược (09 : 39 : 34)
const countdown = ref({
  hours: 9,
  minutes: 39,
  seconds: 34
});

let timer = null;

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
const products = ref<PostData[]>([
  {
    id: 1,
    postTitle: 'Nước tẩy trang Banobagi Derma Radiance Pore làm sạch sâu...',
    postName: 'nuoc-tay-trang-banobagi-derma-radiance-pore',
    meta: {
      origin: 'Hàn Quốc',
      images: [
        'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/00503274_vien_uong_chong_lao_hoa_lam_dep_da_nmn_premium_21600_60v_1865_63e4_large_5bf0c423ec.jpg',
      ],
      salePrice: 'xxx.750đ',
      flag: '🇰🇷',
      // discount: 'xx',
      unit: 'Chai',
      originalPrice: '225.000đ',
      // soldPercent: 35,
    }
  },
  

]);

const onSelectProduct = (product) => {
  console.log('Clicked:', product);
  router.push(`/san-pham/${product.postName}`)
};
</script>

<template>
  <div class="max-w mt-2 p-2 font-sans">

    <div
      class="rounded-2xl overflow-hidden shadow-xl border-2 border-blue-600 bg-gradient-to-b from-blue-600 via-blue-700 to-blue-800">


      <div
        class="relative pt-12 pb-6 px-4 md:px-8 bg-[radial-gradient(ellipse_at_top,_var(--tw-gradient-stops))] from-blue-500 via-blue-700 to-blue-900 rounded-2xl">
        <div
          class="absolute -top-1.5 left-1/2 -translate-x-1/2 flex items-center justify-center w-[280px] sm:w-[340px]">
          <img
            src="https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/Tag_f5e656f4db.png"
            alt="Sản phẩm bán chạy" class="w-full h-auto object-contain select-none pointer-events-none" />
          <span
            class="absolute inset-0 flex items-center justify-center pb-1 text-white font-bold text-sm sm:text-base uppercase tracking-wide whitespace-nowrap drop-shadow-sm">
            Sản phẩm bán chạy
          </span>
        </div>

        <div>
          <div class="relative group h-auto">
            <Swiper v-bind="(swiperOptions as any)" class="pb-2">
              <SwiperSlide v-for="product in products" :key="product.id" class="!h-auto">
                <ProductCard :product="product" badge-text="Chọn mua" @click="onSelectProduct" />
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
