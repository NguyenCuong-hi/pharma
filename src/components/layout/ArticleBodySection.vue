<script setup lang="ts">
import articleApi from '@/services/articleApi';
import { SearchPayload } from '@/services/productApi';
import termApi from '@/services/termApi';
import { toast } from 'frappe-ui';
import { onMounted, ref } from 'vue';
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

const props = defineProps({

});

const isLoading = ref(false)
const keyword = ref('')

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

const subCategories = ref([
  { name: 'Kiến thức y khoa', slug: 'kien-thuc-y-khoa' },
  { name: 'Y học cổ truyền', slug: 'y-hoc-co-truyen' },
  { name: 'Sức khỏe gia đình', slug: 'suc-khoe-gia-dinh' },
  { name: 'Tiêm chủng', slug: 'tiem-chung' },
  { name: 'Tâm lý - Tâm thần', slug: 'tam-ly-tam-than' },
  { name: 'Xét Nghiệm', slug: 'xet-nghiem' },
  { name: 'Hỏi đáp bác sĩ', slug: 'hoi-dap-bac-si' }
])

// 2 bài viết nổi bật ở hàng giữa
const featuredArticles = ref<PostData[]>([])

const categories = ref([])

async function fetchDataCategory() {
  try {
    if (isLoading.value === true) {
      toast.error('Đang xử lý, vui lòng chờ.')
    }

    const body: SearchPayload = {
      keyword: keyword.value || null,
      pageIndex: 1,
      pageSize: 20,
      taxonomy: 'blog'
    }
    const data: any = await termApi.searchPage(body);
    categories.value = data.content || [];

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

    const body: SearchPayload = {
      keyword: keyword.value || null,
      pageIndex: 1,
      pageSize: 20,
      taxonomy: 'blog'
    }
    const data: any = await articleApi.getTopArticle();
    featuredArticles.value = data || []

  } catch (error) {
    console.error('Failed to fetch data:', error)
  }
  finally {
    isLoading.value === false
  }
}

onMounted(() => {
  fetchDataCategory()
  fetchDataTopArticle()
})
</script>

<template>
  <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 md:p-6 mb-4">
    <div class="flex flex-col lg:flex-row lg:items-start justify-between gap-4 pb-5 mb-4">
      <div class="flex flex-col sm:flex-row sm:items-start gap-4 lg:gap-6 flex-1">
        <!-- Tiêu đề chính -->
        <h2 class="text-xl font-bold text-[#1d4ed8] leading-snug shrink-0 sm:w-48">
          Phòng bệnh & Sống khoẻ
        </h2>

        <!-- Danh sách chuyên mục con (có vạch chia bên trái trên màn hình lớn) -->
        <div
          class="flex flex-wrap items-center gap-x-5 gap-y-2 text-sm text-gray-600 sm:border-l sm:border-gray-200 sm:pl-6">
          <a v-for="sub in subCategories" :key="sub.slug" :href="`/chuyen-muc/${sub.slug}`"
            class="hover:text-[#1d4ed8] transition-colors">
            {{ sub.name }}
          </a>
        </div>
      </div>

      <!-- Nút Xem tất cả -->
      <a href="/phong-benh-song-khoe"
        class="inline-flex items-center gap-1 text-sm font-medium text-[#1d4ed8] hover:underline shrink-0 self-start">
        <span>Xem tất cả</span>
        <span class="text-lg leading-none">&rsaquo;</span>
      </a>
    </div>

    <template v-if="featuredArticles && featuredArticles.length > 0">
      <!-- 2. HÀNG GIỮA: BÀI VIẾT NỔI BẬT (Chia lưới 3 cột trên Desktop: Bài 1 chiếm 2 cột, Bài 2 chiếm 1 cột) -->
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 pb-6 border-b border-gray-100">
        <!-- Bài viết 1 (featuredArticles[0]: Có ảnh bên trái + Nội dung bên phải) -->
        <article class="lg:col-span-2 flex flex-col sm:flex-row gap-5 group">
          <a :href="`/bai-viet/${featuredArticles[0].postName}`" class="sm:w-1/2 shrink-0 overflow-hidden rounded-xl">
            <img :src="featuredArticles[0].meta.image" :alt="featuredArticles[0].postTitle"
              class="w-full h-48 sm:h-52 object-cover group-hover:scale-105 transition-transform duration-300" />
          </a>
          <div class="flex flex-col justify-start">
            <a :href="`/bai-viet/${featuredArticles[0].postName}`">
              <h3
                class="text-base sm:text-lg font-bold text-gray-900 group-hover:text-[#1d4ed8] transition-colors leading-snug mb-2.5 line-clamp-3">
                {{ featuredArticles[0].postTitle }}
              </h3>
            </a>
            <p class="text-sm text-gray-600 leading-relaxed line-clamp-4">
              {{ featuredArticles[0].postExcerpt }}
            </p>
          </div>
        </article>

        <!-- Bài viết 2 (featuredArticles[1]: Chỉ có tiêu đề + mô tả ngắn) -->
        <article v-if="featuredArticles.length > 1" class="lg:col-span-1 flex flex-col justify-start group">
          <a :href="`/bai-viet/${featuredArticles[1].postName}`">
            <h3
              class="text-base sm:text-lg font-bold text-gray-900 group-hover:text-[#1d4ed8] transition-colors leading-snug mb-2.5 line-clamp-3">
              {{ featuredArticles[1].postTitle }}
            </h3>
          </a>
          <p class="text-sm text-gray-600 leading-relaxed line-clamp-4">
            {{ featuredArticles[1].postExcerpt }}
          </p>
        </article>
      </div>

      <!-- 3. HÀNG DƯỚI CÙNG: 3 BÀI VIẾT TIẾP THEO (featuredArticles.slice(2, 5)) -->
      <div v-if="featuredArticles.length > 2" class="grid grid-cols-1 md:grid-cols-3 gap-6 pt-5">
        <article v-for="article in featuredArticles.slice(2, 5)" :key="article.id" class="group">
          <a :href="`/bai-viet/${article.postName}`">
            <h4
              class="text-sm sm:text-[15px] font-semibold text-gray-800 group-hover:text-[#1d4ed8] transition-colors leading-snug line-clamp-3">
              {{ article.postTitle }}
            </h4>
          </a>
        </article>
      </div>
    </template>

  </div>
</template>
