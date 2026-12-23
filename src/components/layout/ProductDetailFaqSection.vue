<script setup lang="ts">
import { ref } from 'vue';

// Mở sẵn các mục 1, 2, 5 giống như trong hình mẫu
const openIds = ref([1, 2, 5]);

const faqList = [
  {
    id: 1,
    question: 'Nên sử dụng Viên uống Vitamin Multi Vitas Lab Well trong thời gian bao lâu?',
    answer:
      'Có thể sử dụng Viên uống Vitamin Multi Vitas Lab Well thường xuyên hoặc dùng 3 - 6 tháng, nghỉ 1 - 2 tháng và sử dụng lại.',
  },
  {
    id: 2,
    question: 'Đối tượng nào nên sử dụng Viên uống Vitamin Multi Vitas Lab Well?',
    answer:
      'Viên uống Vitamin Multi Vitas Lab Well phù hợp với người trưởng thành, người mệt mỏi, suy nhược cơ thể cần bổ sung dinh dưỡng.',
  },
  {
    id: 3,
    question: 'Viên uống Vitamin Multi Vitas Lab Well có công dụng gì?',
    answer:
      'Sản phẩm giúp bổ sung các vitamin và khoáng chất thiết yếu cho cơ thể, hỗ trợ nâng cao sức đề kháng và tăng cường sức khỏe.',
  },
  {
    id: 4,
    question: 'Vitamin và khoáng chất có vai trò như thế nào đối với cơ thể?',
    answer:
      'Vitamin và khoáng chất là các vi chất dinh dưỡng thiết yếu tham gia vào quá trình chuyển hóa năng lượng, duy trì hoạt động của hệ miễn dịch, thần kinh, xương khớp và nhiều cơ quan khác.',
  },
  {
    id: 5,
    question: 'Những dấu hiệu nào cho thấy cơ thể đang thiếu vitamin và khoáng chất?',
    answer:
      'Cơ thể đang thiếu hụt vitamin và khoáng chất nếu xuất hiện một số dấu hiệu sau: Mệt mỏi, rụng tóc, da khô, nổi mụn, nhạt miệng, các vấn đề về răng miệng, vàng da, vàng mắt, suy giảm đề kháng,...',
  },
];

const toggleFaq = (id) => {
  if (openIds.value.includes(id)) {
    openIds.value = openIds.value.filter((item) => item !== id);
  } else {
    openIds.value.push(id);
  }
};
</script>

<template>
      <div class=" bg-white rounded-2xl shadow-sm p-4 md:p-6">
      <!-- Section Title -->
      <h2 class="text-xl font-bold text-[#0f172a] mb-4">
        Câu hỏi thường gặp
      </h2>

      <!-- FAQ List -->
      <div class="divide-y divide-gray-200">
        <div
          v-for="item in faqList"
          :key="item.id"
          class="py-4 first:pt-2 last:pb-2"
        >
          <!-- Question Header -->
          <button
            type="button"
            @click="toggleFaq(item.id)"
            class="w-full flex items-center justify-between gap-4 text-left group focus:outline-none"
          >
            <div class="flex items-start sm:items-center gap-2.5">
              <!-- Question Mark Icon -->
              <span
                class="w-5 h-5 rounded-full bg-[#475569] text-white flex items-center justify-center text-xs font-bold flex-shrink-0 mt-0.5 sm:mt-0"
              >
                ?
              </span>
              <span class="font-semibold text-[15px] text-[#0f172a] group-hover:text-[#1d4ed8] transition-colors">
                {{ item.question }}
              </span>
            </div>

            <!-- Chevron Icon -->
            <svg
              :class="[
                'w-5 h-5 text-[#475569] flex-shrink-0 transition-transform duration-200',
                openIds.includes(item.id) ? 'rotate-180' : ''
              ]"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M19 9l-7 7-7-7"
              />
            </svg>
          </button>

          <!-- Answer Content -->
          <div
            v-show="openIds.includes(item.id)"
            class="mt-2.5 text-[15px] text-[#334155] leading-relaxed"
          >
            {{ item.answer }}
          </div>
        </div>
      </div>
    </div>
</template>


