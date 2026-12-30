<script setup lang="ts">
import articleApi from '@/services/articleApi.js'
import { formatDisplayDate } from '@/utils/dateUtils.js'
import { toast } from 'frappe-ui'
import { ChevronRight } from 'lucide-vue-next'
import { computed, onMounted, ref } from 'vue'
import { useRoute } from 'vue-router'
import AppFooter from '../../components/layout/AppFooter.vue'
import AppTopBarHomePage from '../../components/layout/AppTopBarHomePage.vue'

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
const route = useRoute()
const postName = computed(() => route.params.postName as string)
const isLoading = ref(false)

const open = ref(true)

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
  meta?:any
}


const formatPrice = (value) => {
  return value.toLocaleString('vi-VN') + 'đ';
};

const onSelectProduct = (product) => {
  console.log('Clicked:', product);
};

// Trạng thái kích thước chữ: 'default' | 'large'
const fontSize = ref('default')

const article = ref<PostData>({})

const sidebarArticles = ref<PostData[]>([])

async function fetchArticleById(postName: any) {
  try {
    if (isLoading.value === true) {
      toast.error('Đang xử lý, vui lòng chờ.')
    }

    const data: any = await articleApi.getByPostName(postName);

    article.value = {
      ...data,
      postDate: formatDisplayDate(data.postDate),
      postAuthor: data.postAuthor ? data.postAuthor : 'Người kiểm duyệt'
    }


  } catch (error) {
    console.error('Failed to fetch data:', error)
  }
  finally {
    isLoading.value === false
  }
}

async function fetchDataTopArticle() {
  try {
    if (isLoading.value === true) {
      toast.error('Đang xử lý, vui lòng chờ.')
    }

    const data: any = await articleApi.getTopArticle();
    sidebarArticles.value = data || []

  } catch (error) {
    console.error('Failed to fetch data:', error)
  }
  finally {
    isLoading.value === false
  }
}

onMounted(() => {

  if (postName.value) {
    fetchArticleById(postName.value)
    fetchDataTopArticle()
  }
})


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
            {{ article.postTitle }}
          </h1>

          <!-- 2. THANH THÔNG TIN & ĐIỀU CHỈNH CỠ CHỮ -->
          <div
            class="flex flex-wrap items-center justify-between gap-4 pb-5 border-b border-gray-100 text-xs sm:text-sm text-gray-500">
            <!-- Tác giả & Ngày đăng -->
            <div class="flex items-center gap-2">
              <span class="font-medium text-gray-700">{{ article.postAuthor }}</span>
              <span class="text-gray-300">|</span>
              <span>{{ article.postDate }}</span>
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
              {{ article.postExcerpt }}
            </p>
          </div>

          <!-- 4. NỘI DUNG CHI TIẾT BÀI VIẾT -->
          <!-- Dùng v-html để render dữ liệu từ CMS/API và class tùy chỉnh để định dạng các thẻ HTML bên trong -->
          <div v-html="article.postContent"
            class="article-body text-gray-800 leading-relaxed transition-all duration-200"
            :class="fontSize === 'large' ? 'text-lg' : 'text-[15px]'"></div>
        </div>

        <aside class="w-full lg:w-72 shrink-0 bg-[#eef2fa] rounded-2xl p-4 sm:p-5 h-fit">
          <!-- Tiêu đề cột -->
          <div class="font-bold text-lg text-[#1d4ed8] mb-4">
            Bài viết nổi bật
          </div>

          <!-- Danh sách tin tức có ảnh -->
          <div class="space-y-3.5">
            <a v-for="article in sidebarArticles" :key="article.id" :href="`/bai-viet/${article.postName}`"
              class="flex items-start gap-3 group">
              <!-- Ảnh thumbnail bo góc -->
              <div class="w-20 aspect-[4/3] shrink-0 overflow-hidden rounded-lg bg-gray-200">
                <img :src="article?.meta?.image" alt="article.title"
                  class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
              </div>

              <!-- Tiêu đề & Ngày đăng -->
              <div class="flex-1 min-w-0">
                <h4
                  class="font-semibold text-[13px] text-gray-800 group-hover:text-[#1d4ed8] transition-colors leading-snug line-clamp-2">
                  {{ article.postTitle }}
                </h4>
                <div class="text-[11px] text-gray-500 mt-1">
                  {{ article.postDate }}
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
