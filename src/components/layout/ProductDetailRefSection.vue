<template>
          <div>
            <text> Sản phẩm liên quan</text>
          <div class="relative group h-auto">
            <Swiper :modules="[Navigation]" :slides-per-view="2" :space-between="12" :navigation="{
              nextEl: '.custom-next-btn',
              prevEl: '.custom-prev-btn',
            }" :breakpoints="{
                              640: { slidesPerView: 3, spaceBetween: 16 },
                              768: { slidesPerView: 4, spaceBetween: 16 },
                              1024: { slidesPerView: 6, spaceBetween: 16 },
                            }" 
              class="pb-2 ">
              <SwiperSlide v-for="product in products" :key="product.id" class ="!h-auto" >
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
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue';
import { Swiper, SwiperSlide } from 'swiper/vue';
import { Navigation } from 'swiper/modules';
import { Flame, ChevronRight, ChevronLeft } from 'lucide-vue-next';

// Import CSS bắt buộc của Swiper
import 'swiper/css';
import 'swiper/css/navigation';
import ProductCard from './ProductCard.vue';

const props = defineProps({
  product: {
    type: Object,
    required: true,
  },
});

const emit = defineEmits([
  'add-to-cart',
  'find-pharmacy',
  'open-gallery',
  'filter-brand',
  'view-certificate',
  'view-ingredients',
  'view-all-info',
  'scroll-to-reviews',
  'scroll-to-comments',
]);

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



const handleAddToCart = () => {
  emit('add-to-cart', {
    product: props.product,
    unit: selectedUnit.value,
    quantity: quantity.value,
  });
};
</script>
