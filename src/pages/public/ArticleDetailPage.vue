<script setup lang="ts">
import { ChevronRight } from 'lucide-vue-next'
import { ref } from 'vue'
import AppFooter from '../../components/layout/AppFooter.vue'
import AppTopBarHomePage from '../../components/layout/AppTopBarHomePage.vue'
import { Disclosure, DisclosureButton, DisclosurePanel } from '@headlessui/vue'
import ProductCard from '../../components/layout/ProductCard.vue'
import ArticleBodySection from '../../components/layout/ArticleBodySection.vue'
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


const featuredTopics = ref([
  { name: 'Dinh dưỡng', count: 7187, slug: 'dinh-duong' },
  { name: 'Làm đẹp', count: 2885, slug: 'lam-dep' },
  { name: 'Sức khỏe', count: 2130, slug: 'suc-khoe' },
  { name: 'Trẻ sơ sinh', count: 1192, slug: 'tre-so-sinh' },
  { name: 'Giảm cân', count: 1130, slug: 'giam-can' },
  { name: 'Chăm sóc cơ thể', count: 906, slug: 'cham-soc-co-the' },
  { name: 'Mẹ và bé', count: 378, slug: 'me-va-be' }
])

const formatPrice = (value) => {
  return value.toLocaleString('vi-VN') + 'đ';
};

const onSelectProduct = (product) => {
  console.log('Clicked:', product);
};

// Trạng thái kích thước chữ: 'default' | 'large'
const fontSize = ref('default')

// Dữ liệu mẫu của bài viết
const article = ref({
  title: 'Bé trai mắc bệnh giun phổi chuột, bệnh lây từ đâu và cách phòng ngừa?',
  author: 'Quỳnh Trâm',
  publishedAt: '15/12/2026',
  sapo: 'Một bé trai 19 tháng tuổi phải điều trị tại Bệnh viện Nhi đồng 2 trong hai tháng vì viêm não, màng não do nhiễm giun phổi chuột. Ca bệnh được Sức khỏe & Đời sống đưa tin là lời cảnh báo về nguy cơ nhiễm ký sinh trùng từ thực phẩm và môi trường sống. Vậy giun phổi chuột lây sang người bằng cách nào và làm sao để phòng ngừa?',
  // Nội dung HTML (thường nhận về từ API / Rich Text Editor)
  content: `
    <h2>Giun phổi chuột lây sang người qua những con đường nào?</h2>
    <p>Giun phổi chuột có tên khoa học là <em>Angiostrongylus cantonensis</em>, một loại ký sinh trùng có vòng đời chủ yếu liên quan đến chuột và một số loài động vật khác. Chuột là vật chủ chính, nơi giun trưởng thành sinh sống trong động mạch phổi và sinh sản. Ấu trùng sau đó di chuyển lên vùng họng, được chuột nuốt xuống đường tiêu hóa và thải ra ngoài theo phân.</p>
    <p>Trong môi trường tự nhiên, ốc sên, sên trần và một số loài ốc khác có thể ăn phải ấu trùng từ phân chuột. Đây là những vật chủ trung gian giúp ký sinh trùng tiếp tục phát triển. Ngoài ra, tôm nước ngọt, cua đất và ếch cũng có thể mang ấu trùng sau khi ăn phải các loài nhiễm bệnh.</p>
    <p>Con người có thể nhiễm giun phổi chuột (<a href="#benh-angiostrongyliasis">bệnh Angiostrongyliasis</a>) khi vô tình ăn phải những thực phẩm chứa ấu trùng, phổ biến qua các con đường như:</p>
    <ul>
      <li>Ăn ốc, sên, tôm nước ngọt, cua hoặc ếch sống, tái hay chưa được nấu chín kỹ.</li>
    </ul>
  `
})

const sidebarArticles = ref([
  {
    id: 1,
    title: 'Quai bị kiêng gì? Những thực phẩm, thói quen cần tránh khi mắc bệnh',
    date: '15/12/2026',
    image: 'https://placehold.co', // Thay bằng link ảnh thật của bạn
    slug: 'quai-bi-kieng-gi'
  },
  {
    id: 2,
    title: 'Ăn yến mạch hay gạo lứt tốt hơn cho người tiểu đường?',
    date: '14/12/2026',
    image: 'https://placehold.co',
    slug: 'an-yen-mach-hay-gao-lut'
  },
  {
    id: 3,
    title: 'Triệu chứng của tiểu đường tuýp 2 và dấu hiệu nhận biết sớm',
    date: '13/12/2026',
    image: 'https://placehold.co',
    slug: 'trieu-chung-tieu-duong-tuyp-2'
  },
  {
    id: 4,
    title: 'Điều trị sỏi mật như thế nào? Khi nào cần phẫu thuật?',
    date: '12/12/2026',
    image: 'https://placehold.co',
    slug: 'dieu-tri-soi-mat-nhu-the-nao'
  },
  {
    id: 5,
    title: 'Em bé không ăn cơm phải làm sao? Nguyên nhân và cách khắc phục',
    date: '10/12/2026',
    image: 'https://placehold.co',
    slug: 'em-be-khong-an-com'
  }
])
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


      <div class="flex flex-col lg:flex-row gap-6">

        <div class="sm:flex-row sm:items-center justify-between  mb-4">

          <h1 class="text-2xl sm:text-[32px] font-bold text-gray-900 leading-tight mb-4">
            {{ article.title }}
          </h1>

          <!-- 2. THANH THÔNG TIN & ĐIỀU CHỈNH CỠ CHỮ -->
          <div
            class="flex flex-wrap items-center justify-between gap-4 pb-5 border-b border-gray-100 text-xs sm:text-sm text-gray-500">
            <!-- Tác giả & Ngày đăng -->
            <div class="flex items-center gap-2">
              <span class="font-medium text-gray-700">{{ article.author }}</span>
              <span class="text-gray-300">|</span>
              <span>{{ article.publishedAt }}</span>
              <!-- Icon dấu chấm hỏi / thông tin kiểm duyệt -->
              <span title="Thông tin được kiểm duyệt chuyên môn"
                class="inline-flex items-center justify-center w-4 h-4 rounded-full bg-gray-400 text-white text-[10px] font-bold cursor-help">
                ?
              </span>
            </div>

            <!-- Bộ chọn kích thước chữ -->
            <div class="flex items-center gap-2">
              <span class="text-gray-500 mr-1">Kích thước chữ</span>
              <button type="button" @click="fontSize = 'default'"
                class="px-3 py-1 rounded-full text-xs font-medium transition-colors" :class="fontSize === 'default'
                  ? 'bg-[#1d4ed8] text-white'
                  : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                  ">
                Mặc định
              </button>
              <button type="button" @click="fontSize = 'large'"
                class="px-3 py-1 rounded-full text-xs font-medium transition-colors" :class="fontSize === 'large'
                  ? 'bg-[#1d4ed8] text-white'
                  : 'bg-gray-100 text-gray-600 hover:bg-gray-200'
                  ">
                Lớn hơn
              </button>
            </div>
          </div>

          <!-- 3. KHỐI SAPO / TÓM TẮT MỞ ĐẦU (Nền xám nhạt + icon ngoặc kép) -->
          <div class="relative mt-8 mb-7 bg-[#f3f5f8] rounded-xl p-5 sm:p-6">
            <!-- Icon dấu ngoặc kép nằm đè lên góc trên bên trái -->
            <div class="absolute -top-3.5 left-5 text-4xl font-serif font-black text-gray-300 leading-none select-none">
              &ldquo;
            </div>
            <p class="text-gray-800 font-medium leading-relaxed transition-all duration-200"
              :class="fontSize === 'large' ? 'text-lg' : 'text-[15px]'">
              {{ article.sapo }}
            </p>
          </div>

          <!-- 4. NỘI DUNG CHI TIẾT BÀI VIẾT -->
          <!-- Dùng v-html để render dữ liệu từ CMS/API và class tùy chỉnh để định dạng các thẻ HTML bên trong -->
          <div v-html="article.content" class="article-body text-gray-800 leading-relaxed transition-all duration-200"
            :class="fontSize === 'large' ? 'text-lg' : 'text-[15px]'"></div>
        </div>

        <aside class="w-full lg:w-72 shrink-0 bg-[#eef2fa] rounded-2xl p-4 sm:p-5 h-fit">
          <!-- Tiêu đề cột -->
          <div class="font-bold text-lg text-[#1d4ed8] mb-4">
            Bài viết nổi bật
          </div>

          <!-- Danh sách tin tức có ảnh -->
          <div class="space-y-3.5">
            <a v-for="article in sidebarArticles" :key="article.id" :href="`/bai-viet/${article.slug}`"
              class="flex items-start gap-3 group">
              <!-- Ảnh thumbnail bo góc -->
              <div class="w-20 aspect-[4/3] shrink-0 overflow-hidden rounded-lg bg-gray-200">
                <img :src="article.image" :alt="article.title"
                  class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
              </div>

              <!-- Tiêu đề & Ngày đăng -->
              <div class="flex-1 min-w-0">
                <h4
                  class="font-semibold text-[13px] text-gray-800 group-hover:text-[#1d4ed8] transition-colors leading-snug line-clamp-2">
                  {{ article.title }}
                </h4>
                <div class="text-[11px] text-gray-500 mt-1">
                  {{ article.date }}
                </div>
              </div>
            </a>
          </div>

          <!-- Nút Xem tất cả -->
          <div class="mt-5 pt-3 border-t border-blue-200/60 text-center">
            <a href="/bai-viet"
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

<style scoped>
/* Định dạng các thẻ HTML bên trong nội dung bài viết (v-html) */
.article-body :deep(h2) {
  @apply text-lg sm:text-xl font-bold text-gray-900 mt-6 mb-3 leading-snug;
}

.article-body :deep(p) {
  @apply mb-4;
}

.article-body :deep(a) {
  @apply text-[#1d4ed8] hover:underline font-medium;
}

.article-body :deep(ul) {
  @apply list-disc pl-5 space-y-2 mb-4;
}

.article-body :deep(li) {
  @apply pl-1;
}
</style>
