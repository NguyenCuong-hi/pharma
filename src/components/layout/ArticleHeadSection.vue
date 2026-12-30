<script setup lang="ts">
import articleApi from '@/services/articleApi';
import termApi, { SearchPayload } from '@/services/termApi';
import { toast } from 'frappe-ui';
import { onMounted, ref } from 'vue';
import { useRouter } from 'vue-router';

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
  meta?: any
}


const props = defineProps({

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


const router = useRouter();

const isLoading = ref(false)
const keyword = ref('')

const categories = ref([
  { name: 'Phòng bệnh & Sống khoẻ', slug: 'phong-benh-song-khoe' },
  { name: 'Dinh dưỡng', slug: 'dinh-duong' },
  { name: 'Mẹ & bé', slug: 'me-va-be' },
  { name: 'Tin khuyến mãi', slug: 'tin-khuyen-mai' },
  { name: 'Người cao tuổi', slug: 'nguoi-cao-tuoi' },
  { name: 'Khỏe đẹp', slug: 'khoe-dep' },
  { name: 'Giới tính', slug: 'gioi-tinh' },
  { name: 'Tin tức sức khỏe', slug: 'tin-tuc-suc-khoe' },
  { name: 'Truyền thông', slug: 'truyen-thong' }
])

// Trạng thái chuyên mục đang chọn (nếu muốn lọc bài viết tại chỗ)
const activeCategory = ref('')
const sideArticles = ref<PostData[]>([])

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
    sideArticles.value = data || []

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
  <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 md:p-6">
    <h1 class="text-2xl sm:text-[28px] font-bold text-gray-900 mb-4">
      Góc sức khỏe
    </h1>

    <!-- 2. THANH CHUYÊN MỤC DẠNG PILL (Bo tròn) -->
    <div class="flex flex-wrap items-center gap-2.5 mb-6">
      <a v-for="cat in categories" :key="cat.slug" :href="`/bai-viet/${cat.slug}`"
        @click.prevent="activeCategory = cat.slug"
        class="px-3.5 py-1.5 rounded-full text-xs sm:text-[13px] font-medium border transition-colors" :class="activeCategory === cat.slug
          ? 'bg-blue-50 border-blue-600 text-blue-600'
          : 'bg-white border-gray-200 text-gray-700 hover:border-blue-600 hover:text-blue-600'
          ">
        {{ cat.name }}
      </a>
    </div>


    <div v-if="sideArticles && sideArticles.length > 0" class="grid grid-cols-1 lg:grid-cols-12 gap-6 lg:gap-8">

      <article class="lg:col-span-7 group">
        <a :href="`/bai-viet/${sideArticles[0].postName}`" class="block">
          <div class="overflow-hidden rounded-2xl mb-4 bg-gray-100 aspect-[16/10]">
            <img :src="sideArticles[0]?.meta?.image" alt="sideArticles[0].postTitle"
              class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
          </div>
          <h2
            class="text-lg sm:text-xl font-bold text-gray-900 group-hover:text-blue-600 transition-colors leading-snug">
            {{ sideArticles[0].postTitle }}
          </h2>
        </a>
      </article>


      <div v-if="sideArticles.length > 1" class="lg:col-span-5 flex flex-col justify-between gap-4">
        <article v-for="item in sideArticles.slice(1)" :key="item.id" class="group">
          <a :href="`/bai-viet/${item.postName}`" class="flex items-start gap-3.5">
            <div class="w-28 sm:w-32 aspect-[16/10] shrink-0 overflow-hidden rounded-xl bg-gray-100">
              <img :src="item.meta.image" alt="item.postTitle"
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
            </div>
            <h3
              class="text-sm font-semibold text-gray-800 group-hover:text-blue-600 transition-colors leading-snug line-clamp-3">
              {{ item.postTitle }}
            </h3>
          </a>
        </article>
      </div>
    </div>


  </div>
</template>
