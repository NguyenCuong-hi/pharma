<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { Swiper, SwiperSlide } from 'swiper/vue';
import { Navigation } from 'swiper/modules';
import { Flame, ChevronRight, ChevronLeft } from 'lucide-vue-next';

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
const products = ref([
  {
    id: 1,
    origin: 'Hàn Quốc',
    flag: '🇰🇷',
    discount: 'xx',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/00503274_vien_uong_chong_lao_hoa_lam_dep_da_nmn_premium_21600_60v_1865_63e4_large_5bf0c423ec.jpg',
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
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/00503274_vien_uong_chong_lao_hoa_lam_dep_da_nmn_premium_21600_60v_1865_63e4_large_5bf0c423ec.jpg',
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
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/vien_uong_ho_tro_giam_cang_thang_kudos_stress_relief_30v_00053062_2_62c26d1efc.png',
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
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/DSC_09778_398f8a068f.jpg',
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
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/kem_danh_rang_ls_huong_bac_ha_120g_sunstar_gum_00051073_1_2b81e6741c.jpg',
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
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/00503325_sua_rua_mat_ngua_mun_duong_am_va_lam_sang_da_reihaku_hatomugi_acne_care_and_facial_washing_130g_9270_63ed_large_3f5868bde7.jpg',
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

const item = {
  id: 1,
  origin: 'Hàn Quốc',
  flag: '🇰🇷',
  discount: '25',
  image: 'https://placehold.co',
  name: 'Nước tẩy trang Banobagi Derma Radiance Pore làm sạch sâu...',
  salePrice: '168.750đ',
  unit: 'Chai',
  originalPrice: '225.000đ',
  soldPercent: 35,
};

const onSelectProduct = (product) => {
  console.log('Clicked:', product);
  router.push('/san-pham/chi-tiet')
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
            <Swiper :modules="[Navigation]" :slides-per-view="2" :space-between="12" :navigation="{
              nextEl: '.custom-next-btn',
              prevEl: '.custom-prev-btn',
            }" :breakpoints="{
              640: { slidesPerView: 3, spaceBetween: 16 },
              768: { slidesPerView: 4, spaceBetween: 16 },
              1024: { slidesPerView: 6, spaceBetween: 16 },
            }" class="pb-2 ">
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
