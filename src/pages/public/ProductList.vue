<script setup lang="ts">
import { ChevronRight } from 'lucide-vue-next'
import { ref } from 'vue'
import AppFooter from '../../components/layout/AppFooter.vue'
import AppTopBarHomePage from '../../components/layout/AppTopBarHomePage.vue'
import { Disclosure, DisclosureButton, DisclosurePanel } from '@headlessui/vue'
import ProductCard from '../../components/layout/ProductCard.vue'
import { useRouter } from 'vue-router'
const router = useRouter();
// --- DỮ LIỆU MOCKUP CHO TRANG CHI TIẾT SẢN PHẨM ---
const breadcrumbs = ref([
  { label: 'Trang chủ', to: '/' },
  { label: 'Thuốc', to: '/thuc-pham-chuc-nang' },
  { label: 'Bệnh theo mùa', to: '/vitamin-khoang-chat' },
  { label: 'Thuốc ho', to: '/vitamin-tong-hop' },
])

const searchType = ref('product');
const targetSearch = ref('');
const selectedCategories = ref(['Tất cả']);
const selectedTargets = ref(['Tất cả']);
const selectedPrice = ref('');
const activeSort = ref('bestseller');

const open = ref(true)

const categories = [
  'Tất cả',
  'Dầu cá - Omega 3',
  'Bổ não - cải thiện trí nhớ',
  'Vitamin tổng hợp',
  'Thuốc bổ'
];

const targets = [
  'Tất cả',
  'Trẻ em',
  'Người lớn',
  'Phụ nữ có thai',
  'Phụ nữ cho con bú'
];

const priceRanges = [
  'Dưới 100.000đ',
  '100.000đ đến 300.000đ',
  '300.000đ đến 500.000đ'
];

const sortOptions = [
  { label: 'Bán chạy', value: 'bestseller' },
  { label: 'Giá thấp', value: 'price_asc' },
  { label: 'Giá cao', value: 'price_desc' }
];

const products = ref([
  {
    id: 1,
    origin: 'Nhật Bản',
    flag: '🇯🇵',
    name: 'Viên uống bổ sung Omega 3 hỗ trợ não, thị lực và tim mạch OMEGA 3 PLUS...',
    salePrice: '920000đ',
    unit: 'Hộp 120 Viên',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/00503274_vien_uong_chong_lao_hoa_lam_dep_da_nmn_premium_21600_60v_1865_63e4_large_5bf0c423ec.jpg',
    
  },
  {
    id: 2,
    origin: 'Hoa Kỳ',
    flag: '🇺🇸',
    name: 'Viên uống hỗ trợ tốt cho não và mắt Omexxel 3-6-9 Premium (100 viên)',
    salePrice: '453000đ',
    unit: 'Hộp 100 Viên',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/00503274_vien_uong_chong_lao_hoa_lam_dep_da_nmn_premium_21600_60v_1865_63e4_large_5bf0c423ec.jpg',
  },
  {
    id: 3,
    origin: 'Đan Mạch',
    flag: '🇩🇰',
    name: 'Viên uống hỗ trợ sức khoẻ tim mạch, giảm mỡ máu, tốt cho não và thị lực Omega ...',
    salePrice: '363000đ',
    unit: 'Hộp 120 Viên',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/vien_uong_ho_tro_giam_cang_thang_kudos_stress_relief_30v_00053062_2_62c26d1efc.png',
  },
  {
    id: 4,
    origin: 'Hoa Kỳ',
    flag: '🇺🇸',
    name: 'Viên uống hỗ trợ tim mạch, giảm nguy cơ xơ vữa động mạch Omega 3-6-9...',
    salePrice: '168.750đ',
    unit: 'Hộp 100 Viên',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/425x0/filters:quality(90):format(webp)/DSC_09778_398f8a068f.jpg',
  }
]);

const formatPrice = (value) => {
  return value.toLocaleString('vi-VN') + 'đ';
};

const onSelectProduct = (product) => {
  console.log('Clicked:', product);
  router.push('/san-pham/chi-tiet')
};
</script>

<template>
  <div class="min-h-screen flex flex-col bg-gray-50">
    <!-- Header -->
    <AppTopBarHomePage />

    <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-2 py-4 md:py-6 space-y-6">

      <nav aria-label="Breadcrumb" class="flex flex-wrap items-center gap-1.5 text-xs md:text-sm text-gray-500">
        <template v-for="(item, index) in breadcrumbs" :key="index">
          <a :href="item.to" class="text-blue-600 hover:underline transition">
            {{ item.label }}
          </a>
          <ChevronRight v-if="index < breadcrumbs.length - 1" class="w-3.5 h-3.5 text-gray-400 shrink-0" />
        </template>
      </nav>

      <!-- Thanh tìm kiếm theo -->
      <div class="flex flex-wrap items-center gap-4 sm:gap-6 mb-4 sm:mb-6 text-sm">
        <span class="font-medium text-gray-600">Tìm kiếm theo:</span>
        <label class="flex items-center gap-2 cursor-pointer">
          <input type="radio" v-model="searchType" value="product" class="w-4 h-4 text-blue-600 focus:ring-blue-500" />
          <span :class="{ 'font-semibold text-blue-600': searchType === 'product' }">Sản phẩm</span>
        </label>
        <label class="flex items-center gap-2 cursor-pointer">
          <input type="radio" v-model="searchType" value="article" class="w-4 h-4 text-blue-600 focus:ring-blue-500" />
          <span :class="{ 'font-semibold text-blue-600': searchType === 'article' }">Bài viết sức khỏe</span>
        </label>
      </div>

      <div class="flex flex-col lg:flex-row gap-6">

        <aside class="w-full lg:w-64 shrink-0 bg-white rounded-xl p-4 shadow-sm border border-gray-100 h-fit">
          <div class="flex items-center gap-2 font-bold text-base pb-3 border-b border-gray-100">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4h18M6 12h12m-9 8h6" />
            </svg>
            <span>Bộ lọc nâng cao</span>
          </div>

          <Disclosure as="div" class="py-4 border-b border-gray-100" defaultOpen v-slot="{ open }">
            <!-- Nút bấm tiêu đề -->
            <DisclosureButton class="w-full flex justify-between items-center font-semibold text-sm"
              :class="{ 'mb-3': open }">
              <span>Loại sản phẩm</span>
              <span class="text-xs text-gray-400 transition-transform duration-200" :class="{ 'rotate-180': !open }">
                ▲
              </span>
            </DisclosureButton>

            <!-- Nội dung bên trong tự động ẩn/hiện theo biến open -->
            <DisclosurePanel>
              <div class="space-y-2.5 text-sm">
                <label v-for="cat in categories" :key="cat" class="flex items-center gap-2.5 cursor-pointer">
                  <input type="checkbox" v-model="selectedCategories" :value="cat"
                    class="rounded text-blue-600 focus:ring-0" />
                  <span>{{ cat }}</span>
                </label>
              </div>
              <!-- Nút Xem thêm giữ nguyên -->
            </DisclosurePanel>

            
          </Disclosure>


          <Disclosure as="div" class="py-4 border-b border-gray-100" defaultOpen v-slot="{ open }">
            <!-- Nút bấm tiêu đề -->
            <DisclosureButton class="w-full flex justify-between items-center font-semibold text-sm"
              :class="{ 'mb-3': open }">
              <span>Đối tượng sử dụng</span>
              <span class="text-xs text-gray-400 transition-transform duration-200" :class="{ 'rotate-180': !open }">
                ▲
              </span>
            </DisclosureButton>

            <!-- Nội dung bên trong tự động ẩn/hiện theo biến open -->
            <DisclosurePanel>
              <div class="space-y-2.5 text-sm">
                <label v-for="cat in targets" :key="cat" class="flex items-center gap-2.5 cursor-pointer">
                  <input type="checkbox" v-model="selectedCategories" :value="cat"
                    class="rounded text-blue-600 focus:ring-0" />
                  <span>{{ cat }}</span>
                </label>
              </div>
              <!-- Nút Xem thêm giữ nguyên -->
            </DisclosurePanel>

            
          </Disclosure>

          <Disclosure as="div" class="py-4 border-b border-gray-100" defaultOpen v-slot="{ open }">
            <!-- Nút bấm tiêu đề -->
            <DisclosureButton class="w-full flex justify-between items-center font-semibold text-sm"
              :class="{ 'mb-3': open }">
              <span>Giá bán</span>
              <span class="text-xs text-gray-400 transition-transform duration-200" :class="{ 'rotate-180': !open }">
                ▲
              </span>
            </DisclosureButton>

            <!-- Nội dung bên trong tự động ẩn/hiện theo biến open -->
            <DisclosurePanel>
              <div class="space-y-2.5 text-sm">
                <label v-for="cat in priceRanges" :key="cat" class="flex items-center gap-2.5 cursor-pointer">
                  <input type="checkbox" v-model="selectedCategories" :value="cat"
                    class="rounded text-blue-600 focus:ring-0" />
                  <span>{{ cat }}</span>
                </label>
              </div>
              <!-- Nút Xem thêm giữ nguyên -->
            </DisclosurePanel>

            
          </Disclosure>

        </aside>


        <main class="flex-1">
          <!-- Header & Sắp xếp -->
          <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3 mb-2">
            <h2 class="text-lg font-bold text-gray-900">Danh sách sản phẩm</h2>
            <div class="flex items-center gap-2 text-xs">
              <span class="text-gray-500">Sắp xếp theo:</span>
              <button v-for="sort in sortOptions" :key="sort.value" @click="activeSort = sort.value" :class="[
                'px-3.5 py-1.5 rounded-full border transition font-medium',
                activeSort === sort.value
                  ? 'border-blue-600 text-blue-600 bg-white'
                  : 'border-gray-200 text-gray-600 bg-white hover:bg-gray-50'
              ]">
                {{ sort.label }}
              </button>
            </div>
          </div>

          <p class="text-xs text-gray-500 mb-4">
            Lưu ý: Thuốc kê đơn và một số sản phẩm sẽ cần tư vấn từ dược sĩ
          </p>

          <!-- Lưới sản phẩm -->
          <div class="grid grid-cols-2 sm:grid-cols-4 lg:grid-cols-4 gap-2">
            <div v-for="product in products" :key="product.id"
              class="bg-white rounded-xl p-3.5 border border-gray-100 shadow-sm hover:shadow-md transition flex flex-col justify-between">
              <ProductCard  :product="product" badge-text="Chọn mua" @click="onSelectProduct" />
            </div>
          </div>
        </main>

      </div>

    </main>

    <!-- Footer -->
    <AppFooter />
  </div>
</template>
