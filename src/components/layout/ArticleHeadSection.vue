<template>
  <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 md:p-6">
    <h1 class="text-2xl sm:text-[28px] font-bold text-gray-900 mb-4">
      Góc sức khỏe
    </h1>

    <!-- 2. THANH CHUYÊN MỤC DẠNG PILL (Bo tròn) -->
    <div class="flex flex-wrap items-center gap-2.5 mb-6">
      <a
        v-for="cat in categories"
        :key="cat.slug"
        :href="`/goc-suc-khoe/${cat.slug}`"
        @click.prevent="activeCategory = cat.slug"
        class="px-3.5 py-1.5 rounded-full text-xs sm:text-[13px] font-medium border transition-colors"
        :class="
          activeCategory === cat.slug
            ? 'bg-blue-50 border-blue-600 text-blue-600'
            : 'bg-white border-gray-200 text-gray-700 hover:border-blue-600 hover:text-blue-600'
        "
      >
        {{ cat.name }}
      </a>
    </div>

    <!-- 3. LƯỚI BÀI VIẾT CHÍNH (Trái: 1 bài lớn | Phải: 5 bài nhỏ) -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 lg:gap-8">
      <!-- CỘT TRÁI (Chiếm 7/12 cột trên màn hình lớn) -->
      <article class="lg:col-span-7 group">
        <a :href="`/bai-viet/chi-tiet`" class="block">
          <div class="overflow-hidden rounded-2xl mb-4 bg-gray-100 aspect-[16/10]">
            <img
              :src="mainArticle.image"
              :alt="mainArticle.title"
              class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
            />
          </div>
          <h2 class="text-lg sm:text-xl font-bold text-gray-900 group-hover:text-blue-600 transition-colors leading-snug">
            {{ mainArticle.title }}
          </h2>
        </a>
      </article>

      <!-- CỘT PHẢI (Chiếm 5/12 cột trên màn hình lớn) -->
      <div class="lg:col-span-5 flex flex-col justify-between gap-4">
        <article
          v-for="item in sideArticles"
          :key="item.id"
          class="group"
        >
          <a :href="`/bai-viet/chi-tiet`" class="flex items-start gap-3.5">
            <!-- Ảnh thumbnail nhỏ bo góc -->
            <div class="w-28 sm:w-32 aspect-[16/10] shrink-0 overflow-hidden rounded-xl bg-gray-100">
              <img
                :src="item.image"
                :alt="item.title"
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
              />
            </div>
            <!-- Tiêu đề bài viết -->
            <h3 class="text-sm font-semibold text-gray-800 group-hover:text-blue-600 transition-colors leading-snug line-clamp-3">
              {{ item.title }}
            </h3>
          </a>
        </article>
      </div>
    </div>

  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue';
import { Button } from 'frappe-ui';
import {
  ChevronLeft,
  ChevronRight,
  Images,
  RefreshCw,
  ShieldCheck,
  Truck,
  Star,
  Check,
  Minus,
  Plus,
  ChevronsDown,
} from 'lucide-vue-next';
import { useRouter } from 'vue-router';

const props = defineProps({
  product: {
    type: Object,
    required: true,
  },
});

const router = useRouter();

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

// Bài viết chính nổi bật bên trái
const mainArticle = ref({
  title: 'Bé trai mắc bệnh giun phổi chuột, bệnh lây từ đâu và cách phòng ngừa?',
  image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/835x470/filters:format(webp)/lua_dao_adf7bc75d4.png', // Thay bằng link ảnh của bạn
  slug: 'be-trai-mac-benh-giun-phoi-chuot'
})

// Danh sách 5 bài viết phụ bên phải
const sideArticles = ref([
  {
    id: 1,
    title: 'Rách âm đạo khi sinh con là gì? Nguyên nhân, cách xử trí và chăm sóc',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/228x129/filters:format(webp)/11_bece4f266b.png',
    slug: 'rach-am-dao-khi-sinh-con'
  },
  {
    id: 2,
    title: 'Ăn yến mạch hay gạo lứt tốt hơn cho người tiểu đường? Cách chọn và sử dụng',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/228x129/filters:format(webp)/thumb_af1fba232d.png',
    slug: 'an-yen-mach-hay-gao-lut'
  },
  {
    id: 3,
    title: 'Triệu chứng của tiểu đường tuýp 2: Dấu hiệu nhận biết, đối tượng nguy cơ và cách chẩn đoán',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/228x129/filters:format(webp)/1920x1080_3_6f89b3842f.png',
    slug: 'trieu-chung-tieu-duong-tuyp-2'
  },
  {
    id: 4,
    title: 'Điều trị sỏi mật như thế nào? Khi nào cần phẫu thuật và cách theo dõi hồi phục',
    image: 'https://cdn.nhathuoclongchau.com.vn/unsafe/1920x0/filters:quality(90):format(webp)/D_H1_Desktop_1200x367_36daee7e3a.png',
    slug: 'dieu-tri-soi-mat-nhu-the-nao'
  },
  {
    id: 5,
    title: 'Em bé không ăn cơm phải làm sao? Nguyên nhân và cách khắc phục',
    image: 'https://placehold.co',
    slug: 'em-be-khong-an-com-phai-lam-sao'
  }
])

</script>
