<template>
      <div class=" bg-white rounded-2xl shadow-sm p-4 md:p-6">
      <!-- Header -->
      <div class="flex items-baseline gap-1.5 mb-6">
        <h2 class="text-xl font-bold text-[#0f172a]">Đánh giá sản phẩm</h2>
        <span class="text-sm text-[#64748b]">({{ totalReviews }} đánh giá)</span>
      </div>

      <!-- Rating Overview & Breakdown -->
      <div class="flex flex-col sm:flex-row items-start sm:items-center gap-8 pb-6 border-b border-gray-100">
        <!-- Left: Average Score -->
        <div class="flex flex-col items-start min-w-[140px]">
          <span class="text-sm text-[#475569] mb-1">Trung bình</span>
          <div class="flex items-center gap-1.5 mb-3">
            <span class="text-4xl font-bold text-[#0f172a]">{{ averageRating }}</span>
            <svg class="w-7 h-7 text-[#f59e0b]" fill="currentColor" viewBox="0 0 20 20">
              <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
            </svg>
          </div>
          <button
            @click="openReviewModal"
            class="bg-[#1d4ed8] hover:bg-[#1e40af] text-white text-sm font-semibold px-6 py-2.5 rounded-full transition-colors shadow-sm"
          >
            Gửi đánh giá
          </button>
        </div>

        <!-- Right: Star Progress Bars -->
        <div class="flex-1 w-full max-w-md space-y-2">
          <div
            v-for="row in ratingBreakdown"
            :key="row.star"
            class="flex items-center gap-3"
          >
            <!-- 5 Stars Icons -->
            <div class="flex items-center gap-0.5 flex-shrink-0">
              <svg
                v-for="n in 5"
                :key="n"
                :class="[
                  'w-4 h-4',
                  n <= row.star ? 'text-[#f59e0b]' : 'text-[#cbd5e1]'
                ]"
                fill="currentColor"
                viewBox="0 0 20 20"
              >
                <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
              </svg>
            </div>

            <!-- Progress Bar -->
            <div class="flex-1 h-2 bg-[#e2e8f0] rounded-full overflow-hidden">
              <div
                class="h-full bg-[#f59e0b] rounded-full transition-all duration-300"
                :style="{ width: `${(row.count / totalReviews) * 100}%` }"
              ></div>
            </div>

            <!-- Count -->
            <span class="text-xs font-medium text-[#475569] w-7 text-right">
              {{ row.count }}
            </span>
          </div>
        </div>
      </div>

      <!-- Filter Bar -->
      <div class="flex flex-wrap items-center gap-2.5 py-5 border-b border-gray-100">
        <span class="text-sm font-medium text-[#475569] mr-1">Lọc theo:</span>
        <button
          v-for="star in [5, 4, 3, 2, 1]"
          :key="star"
          @click="toggleFilter(star)"
          :class="[
            'px-4 py-1.5 rounded-full text-sm font-medium border transition-colors',
            selectedStar === star
              ? 'bg-[#eff6ff] border-[#1d4ed8] text-[#1d4ed8]'
              : 'bg-white border-gray-300 text-[#475569] hover:bg-gray-50'
          ]"
        >
          {{ star }} sao
        </button>
      </div>

      <!-- Reviews List -->
      <div class="divide-y divide-gray-100 pt-2">
        <div
          v-for="review in filteredReviews"
          :key="review.id"
          class="py-5"
        >
          <!-- Main User Review -->
          <div class="flex items-start gap-3.5">
            <!-- Initials Avatar -->
            <div class="w-10 h-10 rounded-full bg-[#cbd5e1] text-white font-bold text-sm flex items-center justify-center flex-shrink-0">
              {{ review.initials }}
            </div>

            <!-- Review Content -->
            <div class="flex-1">
              <div class="font-bold text-[15px] text-[#0f172a]">
                {{ review.author }}
              </div>

              <!-- Rating Badge -->
              <div class="flex items-center gap-1 mt-0.5 mb-1.5">
                <span class="text-xs font-semibold text-[#475569]">{{ review.rating }}</span>
                <svg class="w-3.5 h-3.5 text-[#f59e0b]" fill="currentColor" viewBox="0 0 20 20">
                  <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z" />
                </svg>
              </div>

              <p class="text-[15px] text-[#1e293b] leading-relaxed">
                {{ review.content }}
              </p>

              <!-- Meta & Reply Button -->
              <div class="flex items-center gap-2 mt-2 text-xs text-[#64748b]">
                <span>{{ review.timeAgo }}</span>
                <span>•</span>
                <button
                  @click="handleReply(review.id)"
                  class="font-semibold text-[#1d4ed8] hover:underline"
                >
                  Trả lời
                </button>
              </div>

              <!-- Pharmacist Nested Replies -->
              <div
                v-if="review.replies && review.replies.length"
                class="mt-4 pl-4 border-l-2 border-gray-200 space-y-4"
              >
                <div
                  v-for="reply in review.replies"
                  :key="reply.id"
                  class="flex items-start gap-3"
                >
                  <!-- Brand / Pharmacist Avatar -->
                  <div class="w-9 h-9 rounded-full bg-[#1d4ed8] text-white flex items-center justify-center flex-shrink-0 font-bold text-xs shadow-xs">
                    LC
                  </div>

                  <div class="flex-1">
                    <div class="flex flex-wrap items-center gap-2 mb-1">
                      <span class="font-bold text-sm text-[#0f172a]">
                        {{ reply.author }}
                      </span>
                      <span class="bg-[#e2e8f0] text-[#475569] text-[11px] font-semibold px-2 py-0.5 rounded">
                        {{ reply.role }}
                      </span>
                    </div>

                    <p class="text-[14.5px] text-[#334155] leading-relaxed whitespace-pre-line">
                      {{ reply.content }}
                    </p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Empty State -->
        <div
          v-if="filteredReviews.length === 0"
          class="py-10 text-center text-sm text-[#64748b]"
        >
          Chưa có đánh giá nào ở mức {{ selectedStar }} sao.
        </div>
      </div>
    </div>
</template>

<script setup>
import { ref, computed } from 'vue';

const totalReviews = 107;
const averageRating = 4.9;
const selectedStar = ref(null);

const ratingBreakdown = [
  { star: 5, count: 102 },
  { star: 4, count: 4 },
  { star: 3, count: 0 },
  { star: 2, count: 0 },
  { star: 1, count: 1 },
];

const reviews = ref([
  {
    id: 1,
    initials: 'GP',
    author: 'Cao Gia Phúc',
    rating: 5,
    content: 'viên này màu như thế nào ạ, em có 1 hũ nhma nó màu mâu có đốm xanh xanh có nên dùng ko ạ',
    timeAgo: '1 tháng trước',
    replies: [
      {
        id: 101,
        author: 'Đỗ Trần Diệu Linh',
        role: 'Dược Sĩ',
        content:
          'Chào Anh Cao Gia Phúc ạ,\nThông thường viên Multi Vitas Lab Well có màu nâu đặc trưng. Tuy nhiên, việc xuất hiện các đốm xanh là dấu hiệu cho thấy viên uống đã bị oxy hóa hoặc hút ẩm do điều kiện bảo quản không đảm bảo. Để an toàn tuyệt đối cho sức khỏe, Anh không nên tiếp tục sử dụng sản phẩm này vì các hoạt chất bên trong có thể đã bị biến chất ạ.',
      },
    ],
  },
]);

const filteredReviews = computed(() => {
  if (!selectedStar.value) return reviews.value;
  return reviews.value.filter((item) => item.rating === selectedStar.value);
});

const toggleFilter = (star) => {
  selectedStar.value = selectedStar.value === star ? null : star;
};

const openReviewModal = () => {
  alert('Mở popup gửi đánh giá sản phẩm');
};

const handleReply = (reviewId) => {
  alert(`Mở khung trả lời cho bình luận #${reviewId}`);
};
</script>

