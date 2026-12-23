
<script setup lang="ts">
import { ref } from 'vue';

// Tabs Sidebar
const tabs = [
  { id: 'mo-ta', label: 'Mô tả sản phẩm' },
  { id: 'cong-dung', label: 'Công dụng' },
  { id: 'cach-dung', label: 'Cách dùng' },
  { id: 'luu-y', label: 'Lưu ý' },
  { id: 'bao-quan', label: 'Bảo quản' },
];

const activeTab = ref('mo-ta');
const fontSize = ref('default'); // 'default' | 'large'

// Purchase Bar State
const unitPrice = 371000;
const selectedUnit = ref('Hộp');
const quantity = ref(1);

const scrollToSection = (id) => {
  activeTab.value = id;
  const el = document.getElementById(id);
  if (el) {
    el.scrollIntoView({ behavior: 'smooth', block: 'start' });
  }
};

const decreaseQty = () => {
  if (quantity.value > 1) quantity.value--;
};

const increaseQty = () => {
  quantity.value++;
};

const formatCurrency = (val) => {
  return val.toLocaleString('vi-VN') + 'đ';
};

const handleBuy = () => {
  alert(`Đã thêm ${quantity.value} ${selectedUnit.value} vào giỏ hàng!`);
};

const handleFindStore = () => {
  alert('Đang mở danh sách nhà thuốc gần bạn...');
};
</script>

<template>
  <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 md:p-6">
      <div class="flex flex-col md:flex-row gap-8">
        
        <!-- Left Sidebar Navigation -->
        <aside class="w-full md:w-56 flex-shrink-0">
          <ul class="space-y-1">
            <li v-for="tab in tabs" :key="tab.id">
              <button
                @click="scrollToSection(tab.id)"
                :class="[
                  'w-full text-left px-4 py-3 rounded-lg text-[15px] transition-colors',
                  activeTab === tab.id
                    ? 'bg-[#f1f5f9] font-bold text-[#0f172a]'
                    : 'text-[#64748b] hover:bg-gray-50 font-medium'
                ]"
              >
                {{ tab.label }}
              </button>
            </li>
          </ul>
        </aside>

        <!-- Right Content Area -->
        <main class="flex-1">
          <!-- Header & Font Size Toggle -->
          <div class="flex flex-wrap items-center justify-between gap-4 mb-5">
            <h1 class="text-xl md:text-2xl font-bold text-[#0f172a]">
              Viên nén Multi Vitas là gì?
            </h1>

            <div class="flex items-center gap-2 text-sm">
              <span class="text-[#64748b] mr-1">Kích thước chữ</span>
              <button
                @click="fontSize = 'default'"
                :class="[
                  'px-3.5 py-1 rounded-full font-medium transition-colors border',
                  fontSize === 'default'
                    ? 'bg-[#1d4ed8] text-white border-[#1d4ed8]'
                    : 'bg-white text-[#475569] border-gray-300 hover:bg-gray-50'
                ]"
              >
                Mặc định
              </button>
              <button
                @click="fontSize = 'large'"
                :class="[
                  'px-3.5 py-1 rounded-full font-medium transition-colors border',
                  fontSize === 'large'
                    ? 'bg-[#1d4ed8] text-white border-[#1d4ed8]'
                    : 'bg-white text-[#475569] border-gray-300 hover:bg-gray-50'
                ]"
              >
                Lớn hơn
              </button>
            </div>
          </div>

          <!-- Dynamic Font Size Content Wrapper -->
          <div
            :class="[
              'space-y-4 leading-relaxed text-[#334155] transition-all duration-200',
              fontSize === 'large' ? 'text-[17px]' : 'text-[15px]'
            ]"
          >
            <h2 id="mo-ta" class="text-lg font-bold text-[#0f172a]">
              Mô tả sản phẩm
            </h2>

            <p class="font-bold text-[#0f172a]">
              Multi Vitas Lab Well: Bổ sung vitamin, khoáng chất, giúp nâng cao sức đề kháng và tăng cường sức khỏe
            </p>

            <ul class="space-y-3.5">
              <li class="flex items-start gap-2.5">
                <span class="w-1.5 h-1.5 rounded-full bg-amber-500 mt-2.5 flex-shrink-0"></span>
                <div>
                  <strong class="text-[#0f172a]">Bổ sung vitamin và khoáng chất thiết yếu cho cơ thể:</strong>
                  Multi Vitas Lab Well kết hợp nhiều vitamin và khoáng chất trong cùng công thức, có công dụng giúp nâng cao sức đề kháng và tăng cường sức khỏe. Sản phẩm hướng đến người trưởng thành, đặc biệt người mệt mỏi, suy nhược cơ thể cần bổ sung dinh dưỡng.
                </div>
              </li>

              <li class="flex items-start gap-2.5">
                <span class="w-1.5 h-1.5 rounded-full bg-amber-500 mt-2.5 flex-shrink-0"></span>
                <div>
                  <strong class="text-[#0f172a]">Công thức đa vitamin kết hợp nhiều khoáng chất:</strong>
                  Thành phần chính gồm vitamin A, C, D, E, K, B1, B2, B3, B6, B12, Folate, Biotin và Acid Pantothenic. Công thức còn kết hợp Canxi, Sắt, Phốt pho, I-ốt, Ma giê, Kẽm, Selen, Đồng, Crom, Molybdenum, Chloride và Kali.
                </div>
              </li>

              <li class="flex items-start gap-2.5">
                <span class="w-1.5 h-1.5 rounded-full bg-amber-500 mt-2.5 flex-shrink-0"></span>
                <div>
                  <strong class="text-[#0f172a]">Kết hợp nhân sâm Hàn Quốc cùng Lycopene và Lutein:</strong>
                  Bên cạnh vitamin và khoáng chất, Multi Vitas Lab Well còn có Korean ginseng extract, Lycopene và Lutein. Công thức tiếp tục được bổ sung Choline, Inositol và Vanadium, tạo nên sự kết hợp đa dạng thành phần trong mỗi viên.
                </div>
              </li>

              <li class="flex items-start gap-2.5">
                <span class="w-1.5 h-1.5 rounded-full bg-amber-500 mt-2.5 flex-shrink-0"></span>
                <div>
                  <strong class="text-[#0f172a]">Hướng đến người mệt mỏi, suy nhược cần bổ sung dinh dưỡng:</strong>
                  Đây là những nhóm đối tượng được xác định sử dụng Multi Vitas Lab Well bên cạnh người trưởng thành. Công dụng bổ sung vitamin và khoáng chất thiết yếu được kết hợp với định hướng giúp nâng cao sức đề kháng, tăng cường sức khỏe.
                </div>
              </li>
            </ul>

            <p class="pt-1">
              Multi Vitas Lab Well nổi bật với công thức phối hợp đa dạng vitamin, khoáng chất cùng chiết xuất nhân sâm Hàn Quốc, Lycopene và nhiều thành phần khác. Sản phẩm bổ sung vitamin và khoáng chất thiết yếu cho cơ thể, giúp nâng cao sức đề kháng, tăng cường sức khỏe, phù hợp với người trưởng thành và người mệt mỏi, suy nhược cơ thể cần bổ sung dinh dưỡng.
            </p>
          </div>
        </main>
      </div>
    </div>

    <!-- Bottom Sticky Purchase Bar -->
    <div class="max-w-5xl mx-auto mt-12 sticky bottom-4 z-40">
      <div class="bg-white rounded-2xl shadow-[0_8px_30px_rgb(0,0,0,0.08)] border border-gray-100 px-5 py-3.5 flex flex-wrap items-center justify-between gap-4">
        
        <!-- Product Thumbnail & Title -->
        <div class="flex items-center gap-3 min-w-[200px]">
          <img
            src="https://placeholder.com"
            alt="Multi Vitas"
            class="w-12 h-12 object-contain rounded-lg border border-gray-100 p-1"
          />
          <div class="text-sm font-semibold text-[#0f172a] leading-snug max-w-[180px] line-clamp-2">
            Viên uống bổ sung vitamin và khoáng...
          </div>
        </div>

        <!-- Price & Unit Selector -->
        <div class="flex items-center gap-4">
          <span class="text-lg font-bold text-[#1d4ed8]">
            {{ formatCurrency(unitPrice * quantity) }}
          </span>

          <div class="relative">
            <select
              v-model="selectedUnit"
              class="appearance-none bg-white border border-gray-300 rounded-full pl-4 pr-9 py-1.5 text-sm font-medium text-[#334155] focus:outline-none focus:border-[#1d4ed8] cursor-pointer"
            >
              <option value="Hộp">Hộp</option>
              <option value="Vỉ">Vỉ</option>
            </select>
            <svg
              class="w-4 h-4 text-gray-500 absolute right-3 top-1/2 -translate-y-1/2 pointer-events-none"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
            </svg>
          </div>
        </div>

        <!-- Quantity Stepper -->
        <div class="flex items-center border border-gray-300 rounded-full overflow-hidden">
          <button
            @click="decreaseQty"
            :disabled="quantity <= 1"
            class="px-3.5 py-1.5 text-gray-600 hover:bg-gray-100 disabled:opacity-40 transition-colors"
          >
            −
          </button>
          <span class="px-3 py-1.5 text-sm font-semibold text-[#0f172a] border-x border-gray-200 min-w-[36px] text-center">
            {{ quantity }}
          </span>
          <button
            @click="increaseQty"
            class="px-3.5 py-1.5 text-gray-600 hover:bg-gray-100 transition-colors"
          >
            +
          </button>
        </div>

        <!-- Action Buttons -->
        <div class="flex items-center gap-3">
          <button
            @click="handleBuy"
            class="bg-[#1d4ed8] hover:bg-[#1e40af] text-white font-semibold text-sm px-7 py-2.5 rounded-full transition-colors shadow-sm"
          >
            Chọn mua
          </button>
          <button
            @click="handleFindStore"
            class="bg-[#eff6ff] hover:bg-[#dbeafe] text-[#1d4ed8] font-semibold text-sm px-6 py-2.5 rounded-full transition-colors"
          >
            Tìm nhà thuốc
          </button>
        </div>

      </div>
    </div>
</template>


