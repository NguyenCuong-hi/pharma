<template>
    <div class=" bg-white rounded-2xl shadow-sm p-4 md:p-6">
      <!-- Header -->
      <div class="flex items-baseline gap-1.5 mb-4">
        <h2 class="text-xl font-bold text-[#0f172a]">Hỏi đáp</h2>
        <span class="text-sm text-[#64748b]">({{ totalComments }} bình luận)</span>
      </div>

      <!-- Primary Action Button -->
      <div class="pb-6 border-b border-gray-100">
        <button
          @click="openCommentModal"
          class="bg-[#1d4ed8] hover:bg-[#1e40af] text-white text-sm font-semibold px-6 py-2.5 rounded-full transition-colors shadow-sm"
        >
          Gửi bình luận
        </button>
      </div>

      <!-- Filter Bar -->
      <div class="flex flex-wrap items-center gap-2.5 py-5">
        <span class="text-sm font-medium text-[#475569] mr-1">Lọc theo:</span>
        
        <button
          v-for="option in sortOptions"
          :key="option.value"
          @click="selectedSort = option.value"
          :class="[
            'relative overflow-hidden px-4 py-1.5 rounded-full text-sm font-medium border transition-colors',
            selectedSort === option.value
              ? 'bg-white border-[#1d4ed8] text-[#1d4ed8]'
              : 'bg-white border-gray-300 text-[#475569] hover:bg-gray-50'
          ]"
        >
          {{ option.label }}

          <!-- Active Corner Checkmark Badge -->
          <span
            v-if="selectedSort === option.value"
            class="absolute top-0 right-0 w-4 h-4 bg-[#1d4ed8] text-white flex items-center justify-center rounded-bl-md"
          >
            <svg class="w-2.5 h-2.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7" />
            </svg>
          </span>
        </button>
      </div>

      <!-- Comments Thread List -->
      <div class="divide-y divide-gray-100">
        <div
          v-for="comment in sortedComments"
          :key="comment.id"
          class="py-5 first:pt-2"
        >
          <!-- Parent Question -->
          <div class="flex items-start gap-3.5">
            <!-- Initials Avatar -->
            <div class="w-10 h-10 rounded-full bg-[#cbd5e1] text-white font-bold text-sm flex items-center justify-center flex-shrink-0">
              {{ comment.initials }}
            </div>

            <!-- Question Body -->
            <div class="flex-1">
              <div class="font-bold text-[15px] text-[#0f172a] mb-1">
                {{ comment.author }}
              </div>

              <p class="text-[15px] text-[#1e293b] leading-relaxed">
                {{ comment.content }}
              </p>

              <!-- Meta & Reply Action -->
              <div class="flex items-center gap-2 mt-2 text-xs text-[#64748b]">
                <span>{{ comment.timeAgo }}</span>
                <span>•</span>
                <button
                  @click="handleReply(comment.id)"
                  class="font-semibold text-[#1d4ed8] hover:underline"
                >
                  Trả lời
                </button>
              </div>

              <!-- Nested Replies with Connecting Line -->
              <div
                v-if="comment.replies && comment.replies.length"
                class="mt-4 space-y-4 relative"
              >
                <div
                  v-for="reply in comment.replies"
                  :key="reply.id"
                  class="relative flex items-start gap-3 pl-4 border-l border-gray-200"
                >
                  <!-- Brand / Pharmacist Avatar -->
                  <div class="w-9 h-9 rounded-full bg-[#1d4ed8] text-white flex items-center justify-center flex-shrink-0 font-bold text-[11px] shadow-xs">
                    LC
                  </div>

                  <div class="flex-1">
                    <div class="flex flex-wrap items-center gap-2 mb-1">
                      <span class="font-bold text-sm text-[#0f172a]">
                        {{ reply.author }}
                      </span>
                      <span
                        v-if="reply.role"
                        class="bg-[#e2e8f0] text-[#475569] text-[11px] font-semibold px-2 py-0.5 rounded"
                      >
                        {{ reply.role }}
                      </span>
                    </div>

                    <p class="text-[14.5px] text-[#334155] leading-relaxed whitespace-pre-line">
                      {{ reply.content }}
                    </p>

                    <!-- Reply Meta & Action -->
                    <div class="flex items-center gap-2 mt-2 text-xs text-[#64748b]">
                      <span>{{ reply.timeAgo }}</span>
                      <span>•</span>
                      <button
                        @click="handleReply(comment.id, reply.author)"
                        class="font-semibold text-[#1d4ed8] hover:underline"
                      >
                        Trả lời
                      </button>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
</template>

<script setup>
import { ref, computed } from 'vue';

const totalComments = 1128;
const selectedSort = ref('newest');

const sortOptions = [
  { label: 'Mới nhất', value: 'newest' },
  { label: 'Cũ nhất', value: 'oldest' },
];

const comments = ref([
  {
    id: 1,
    initials: 'TA',
    author: 'Nguyễn Thượng Ân',
    content: 'Người bệnh tiểu đường có uống được Multi Vitas không, tôi vừa mua 1 hộp của Long Châu',
    timeAgo: '11 ngày trước',
    timestamp: 1733270400000,
    replies: [
      {
        id: 101,
        author: 'Vanntp@Fpt.Com',
        role: 'Dược Sĩ',
        content:
          'Chào chị Ân,\nDạ nếu đường huyết được kiểm soát ổn định chị có thể dùng và theo dõi thêm ạ.\nNhà thuốc thông tin đến chị.',
        timeAgo: '11 ngày trước',
      },
    ],
  },
]);

const sortedComments = computed(() => {
  const list = [...comments.value];
  if (selectedSort.value === 'newest') {
    return list.sort((a, b) => b.timestamp - a.timestamp);
  }
  return list.sort((a, b) => a.timestamp - b.timestamp);
});

const openCommentModal = () => {
  alert('Mở popup gửi câu hỏi bình luận mới');
};

const handleReply = (commentId, replyTo = '') => {
  const target = replyTo ? `phản hồi của ${replyTo}` : `bình luận #${commentId}`;
  alert(`Mở khung trả lời ${target}`);
};
</script>
