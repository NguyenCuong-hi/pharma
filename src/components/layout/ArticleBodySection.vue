<template>
  <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 md:p-6">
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

    <!-- 2. HÀNG GIỮA: BÀI VIẾT NỔI BẬT (Chia lưới 3 cột trên Desktop: Bài 1 chiếm 2 cột, Bài 2 chiếm 1 cột) -->
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 pb-6 border-b border-gray-100">
      <!-- Bài viết 1 (Có ảnh bên trái + Nội dung bên phải) -->
      <article class="lg:col-span-2 flex flex-col sm:flex-row gap-5 group">
        <a :href="`/bai-viet/${featuredArticles[0].slug}`" class="sm:w-1/2 shrink-0 overflow-hidden rounded-xl">
          <img :src="featuredArticles[0].image" :alt="featuredArticles[0].title"
            class="w-full h-48 sm:h-52 object-cover group-hover:scale-105 transition-transform duration-300" />
        </a>
        <div class="flex flex-col justify-start">
          <a :href="`/bai-viet/${featuredArticles[0].slug}`">
            <h3
              class="text-base sm:text-lg font-bold text-gray-900 group-hover:text-[#1d4ed8] transition-colors leading-snug mb-2.5 line-clamp-3">
              {{ featuredArticles[0].title }}
            </h3>
          </a>
          <p class="text-sm text-gray-600 leading-relaxed line-clamp-4">
            {{ featuredArticles[0].excerpt }}
          </p>
        </div>
      </article>

      <!-- Bài viết 2 (Chỉ có tiêu đề + mô tả ngắn) -->
      <article class="lg:col-span-1 flex flex-col justify-start group">
        <a :href="`/bai-viet/${featuredArticles[1].slug}`">
          <h3
            class="text-base sm:text-lg font-bold text-gray-900 group-hover:text-[#1d4ed8] transition-colors leading-snug mb-2.5 line-clamp-3">
            {{ featuredArticles[1].title }}
          </h3>
        </a>
        <p class="text-sm text-gray-600 leading-relaxed line-clamp-4">
          {{ featuredArticles[1].excerpt }}
        </p>
      </article>
    </div>

    <!-- 3. HÀNG DƯỚI CÙNG: 3 BÀI VIẾT LIÊN QUAN -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 pt-5">
      <article v-for="article in bottomArticles" :key="article.id" class="group">
        <a :href="`/bai-viet/${article.slug}`">
          <h4
            class="text-sm sm:text-[15px] font-semibold text-gray-800 group-hover:text-[#1d4ed8] transition-colors leading-snug line-clamp-3">
            {{ article.title }}
          </h4>
        </a>
      </article>
    </div>
  </div>
</template>

<script setup>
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
const featuredArticles = ref([
  {
    id: 1,
    title: 'Quai bị kiêng gì? Những thực phẩm, thói quen cần tránh và lưu ý về dinh dưỡng',
    excerpt: 'Câu hỏi quai bị kiêng gì thường khiến người bệnh băn khoăn để tránh làm tình trạng sưng đau tuyến nước bọt trầm trọng hơn. Việc kiêng khem sai...',
    image: 'https://unsplash.com', // Thay bằng link ảnh thật của bạn
    slug: 'quai-bi-kieng-gi'
  },
  {
    id: 2,
    title: 'Điều trị sỏi mật như thế nào? Khi nào cần phẫu thuật và cách theo dõi hồi phục',
    excerpt: 'Phương pháp điều trị sỏi mật rất đa dạng, từ theo dõi bảo tồn, dùng thuốc đến can thiệp ngoại khoa như phẫu thuật cắt túi mật hay nội soi mật tụy ngược dòng. Việ...',
    image: null, // Không có ảnh nên sẽ hiển thị dạng text chiếm trọn cột
    slug: 'dieu-tri-soi-mat-nhu-the-nao'
  }
])

// 3 bài viết phụ ở hàng dưới cùng
const bottomArticles = ref([
  {
    id: 3,
    title: 'Triệu chứng của tiểu đường tuýp 2: Dấu hiệu nhận biết, đối tượng nguy cơ và cách chẩn đoán',
    slug: 'trieu-chung-tieu-duong-tuyp-2'
  },
  {
    id: 4,
    title: 'Ăn yến mạch hay gạo lứt tốt hơn cho người tiểu đường? Cách chọn và sử dụng',
    slug: 'an-yen-mach-hay-gao-lut'
  },
  {
    id: 5,
    title: 'Rách âm đạo khi sinh con là gì? Nguyên nhân, cách xử trí và chăm sóc',
    slug: 'rach-am-dao-khi-sinh-con'
  }
])

</script>
