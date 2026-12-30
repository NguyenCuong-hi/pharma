<script setup lang="ts">
import { ChevronRight } from 'lucide-vue-next'
import { ref } from 'vue'
import AppFooter from '../../components/layout/AppFooter.vue'
import AppTopBarHomePage from '../../components/layout/AppTopBarHomePage.vue'
import { Disclosure, DisclosureButton, DisclosurePanel } from '@headlessui/vue'
import ProductCard from '../../components/layout/ProductCard.vue'
import ArticleBodySection from '../../components/layout/ArticleBodySection.vue'
import { useRouter } from 'vue-router'
import ArticleHeadSection from '../../components/layout/ArticleHeadSection.vue'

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

const router = useRouter();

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




const featuredTopics = ref([
  { name: 'Dinh dưỡng', count: 7187, slug: 'dinh-duong' },
  { name: 'Làm đẹp', count: 2885, slug: 'lam-dep' },
  { name: 'Sức khỏe', count: 2130, slug: 'suc-khoe' },
  { name: 'Trẻ sơ sinh', count: 1192, slug: 'tre-so-sinh' },
  { name: 'Giảm cân', count: 1130, slug: 'giam-can' },
  { name: 'Chăm sóc cơ thể', count: 906, slug: 'cham-soc-co-the' },
  { name: 'Mẹ và bé', count: 378, slug: 'me-va-be' }
])

const formatPrice = (value : any) => {
  return value.toLocaleString('vi-VN') + 'đ';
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

      <ArticleHeadSection  />
      <div class="flex flex-col lg:flex-row gap-6">

        <div class="sm:flex-row sm:items-center justify-between  mb-4 gap-3">

          <ArticleBodySection />
          <ArticleBodySection />
          <ArticleBodySection />
        </div>

        <aside class="w-full lg:w-64 shrink-0 bg-[#eef2fa] rounded-2xl p-5 h-fit">
          <!-- Tiêu đề -->
          <div class="font-bold text-lg text-[#1d4ed8] mb-4">
            Chuyên đề nổi bật
          </div>

          <!-- Danh sách chuyên đề -->
          <div class="space-y-4">
            <a v-for="topic in featuredTopics" :key="topic.slug" :href="`/chuyen-de/${topic.slug}`" class="block group">
              <div class="font-semibold text-sm text-gray-800 group-hover:text-[#1d4ed8] transition-colors">
                # {{ topic.name }}
              </div>
              <div class="text-xs text-gray-500 mt-0.5">
                {{ topic.count }} bài viết
              </div>
            </a>
          </div>

          <!-- Nút Xem tất cả -->
          <div class="mt-5 text-center">
            <a href="/chuyen-de"
              class="inline-flex items-center justify-center gap-1.5 text-sm font-semibold text-[#1d4ed8] hover:underline">
              <span>Xem tất cả</span>
              <span class="text-base leading-none">&rsaquo;</span>
            </a>
          </div>
        </aside>




      </div>

    </main>

    <!-- Footer -->
    <AppFooter />
  </div>
</template>
