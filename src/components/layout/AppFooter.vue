<script setup lang="ts">
import { Button } from 'frappe-ui'
import { MapPin, ArrowUp, QrCode } from 'lucide-vue-next'
import { ref } from 'vue'

// Dữ liệu các cột liên kết để dễ bảo trì và cập nhật
const aboutLinks = [
  'Giới thiệu',
  'Hệ thống cửa hàng',
  'Giấy phép kinh doanh',
  'Quy chế hoạt động',
  'Chính sách đặt cọc',
  'Chính sách nội dung',
  'Chính sách đổi trả thuốc',
  'Chính sách giao hàng',
  'Chính sách thanh toán',
  'Kiểm tra hóa đơn điện tử',
  'Chính sách bảo mật dữ liệu cá nhân',
]

const categoryLinks = [
  'Thực phẩm chức năng',
  'Dược mỹ phẩm',
  'Thuốc',
  'Chăm sóc cá nhân',
  'Trang thiết bị y tế',
  'Đặt thuốc online',
  'Tiêm chủng Long Châu',
]

const exploreLinks = [
  'Góc sức khoẻ',
  'Tra cứu thuốc',
  'Tra cứu dược chất',
  'Tra cứu dược liệu',
  'Bệnh thường gặp',
  'Bệnh viện',
  'Đội ngũ chuyên môn',
  'Tin tức tuyển dụng',
  'Tin tức sự kiện',
]

const hotlines = [
  { title: 'Tư vấn mua hàng', phone: '18006928', branch: '(Nhánh 1)' },
  { title: 'Tư vấn Tiêm chủng', phone: '18006928', branch: '(Nhánh 2)' },
  { title: 'Tư vấn Xét nghiệm', phone: '18006928', branch: '(Nhánh 3)' },
  {
    title: 'Góp ý, khiếu nại và tiếp nhận cảnh báo thông tin vi phạm',
    phone: '18006928',
    branch: '(Nhánh 4)',
  },
]

const openSections = ref({
  about: false,
  category: false,
  explore: false,
})

const toggleSection = (key) => {
  openSections.value[key] = !openSections.value[key]
}

// Hàm cuộn mượt lên đầu trang
const scrollToTop = () => {
  window.scrollTo({ top: 0, behavior: 'smooth' })
}
</script>

<template>
  <footer class="bg-white border-t border-gray-200 text-gray-700 relative">
    <div class="bg-green-600 text-white">
      <div
        class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex flex-col sm:flex-row items-center justify-between gap-4">
        <div class="flex items-center gap-2.5 text-center sm:text-left">
          <MapPin class="w-6 h-6 shrink-0 fill-white text-green-600" />
          <span class="text-lg sm:text-xl font-medium">
            Xem địa chỉ nhà thuốc
          </span>
        </div>

        <Button variant="solid"
          class="!bg-white hover:!bg-blue-50 !text-green-600 !font-medium !px-5 !py-2.5 !h-auto !rounded-full shadow-sm whitespace-nowrap"
          @click="$emit('view-stores')">
          Xem địa chỉ nhà thuốc
        </Button>
      </div>
    </div>

    <!-- 2. Nội dung chính 5 cột -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-10">
      <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-2 sm:gap-8 text-sm">

        <!-- Cột 1: Về chúng tôi -->
        <div class="border-b border-gray-100 sm:border-none pb-3 sm:pb-0">
          <button type="button"
            class="w-full flex items-center justify-between py-2 sm:py-0 sm:mb-3.5 text-left cursor-pointer sm:cursor-default"
            @click="toggleSection('about')">
            <h3 class="font-bold text-gray-800 uppercase text-xs tracking-wider">
              VỀ CHÚNG TÔI
            </h3>
            <ChevronDown class="w-4 h-4 text-gray-500 transition-transform duration-200 sm:hidden"
              :class="{ 'rotate-180': openSections.about }" />
          </button>
          <ul class="space-y-2.5 mt-2 sm:mt-0" :class="openSections.about ? 'block' : 'hidden sm:block'">
            <li v-for="(item, idx) in aboutLinks" :key="idx">
              <a href="#" class="text-[#1250DC] hover:underline transition">
                {{ item }}
              </a>
            </li>
          </ul>
        </div>

        <!-- Cột 2: Danh mục -->
        <div class="border-b border-gray-100 sm:border-none pb-3 sm:pb-0">
          <button type="button"
            class="w-full flex items-center justify-between py-2 sm:py-0 sm:mb-3.5 text-left cursor-pointer sm:cursor-default"
            @click="toggleSection('category')">
            <h3 class="font-bold text-gray-800 uppercase text-xs tracking-wider">
              DANH MỤC
            </h3>
            <ChevronDown class="w-4 h-4 text-gray-500 transition-transform duration-200 sm:hidden"
              :class="{ 'rotate-180': openSections.category }" />
          </button>
          <ul class="space-y-2.5 mt-2 sm:mt-0" :class="openSections.category ? 'block' : 'hidden sm:block'">
            <li v-for="(item, idx) in categoryLinks" :key="idx">
              <a href="#" class="text-[#1250DC] hover:underline transition">
                {{ item }}
              </a>
            </li>
          </ul>
        </div>

        <!-- Cột 3: Tìm hiểu thêm -->
        <div class="border-b border-gray-100 sm:border-none pb-3 sm:pb-0">
          <button type="button"
            class="w-full flex items-center justify-between py-2 sm:py-0 sm:mb-3.5 text-left cursor-pointer sm:cursor-default"
            @click="toggleSection('explore')">
            <h3 class="font-bold text-gray-800 uppercase text-xs tracking-wider">
              TÌM HIỂU THÊM
            </h3>
            <ChevronDown class="w-4 h-4 text-gray-500 transition-transform duration-200 sm:hidden"
              :class="{ 'rotate-180': openSections.explore }" />
          </button>
          <ul class="space-y-2.5 mt-2 sm:mt-0" :class="openSections.explore ? 'block' : 'hidden sm:block'">
            <li v-for="(item, idx) in exploreLinks" :key="idx">
              <a href="#" class="text-[#1250DC] hover:underline transition">
                {{ item }}
              </a>
            </li>
          </ul>
        </div>

        <!-- Cột 5: Kết nối & Tải ứng dụng -->
        <div class="pt-4 sm:pt-0">
          <h3 class="font-bold text-gray-800 uppercase mb-3.5 text-xs tracking-wider">
            KẾT NỐI VỚI CHÚNG TÔI
          </h3>
          <div class="flex items-center gap-3 mb-6">
            <a href="#" aria-label="Facebook"
              class="w-8 h-8 rounded-full bg-[#1877F2] text-white flex items-center justify-center font-bold hover:opacity-90 transition">
              f
            </a>
            <a href="#" aria-label="Zalo"
              class="w-8 h-8 rounded-full border border-[#0068FF] text-[#0068FF] text-[10px] font-extrabold flex items-center justify-center hover:bg-blue-50 transition">
              Zalo
            </a>
            <a href="#" aria-label="TikTok"
              class="w-8 h-8 rounded-full bg-black text-white text-xs font-bold flex items-center justify-center hover:opacity-80 transition">
              ♪
            </a>
            <a href="#" aria-label="YouTube"
              class="w-8 h-8 rounded-full bg-[#FF0000] text-white text-xs flex items-center justify-center hover:opacity-90 transition">
              ▶
            </a>
          </div>

          <h3 class="font-bold text-gray-800 uppercase mb-3 text-xs tracking-wider">
            TẢI ỨNG DỤNG LONG CHÂU
          </h3>
          <div class="p-2 border border-gray-200 rounded-lg inline-block bg-white shadow-sm">
            <QrCode class="w-24 h-24 text-gray-800" />
          </div>
        </div>
      </div>
    </div>


    <!-- 3. Nút nổi góc dưới bên phải (Tư vấn & Lên đầu trang) -->
    <div class="fixed bottom-5 right-5 flex flex-col items-center gap-3 z-40">
      <button type="button" class="flex flex-col items-center group cursor-pointer" @click="$emit('open-chat')">
        <div
          class="w-12 h-12 rounded-full bg-blue-100 border-2 border-[#1250DC] flex items-center justify-center shadow-md group-hover:scale-105 transition">
          <span class="text-xl">👩‍⚕️</span>
        </div>
        <span class="bg-[#1250DC] text-white text-[11px] font-medium px-2.5 py-0.5 rounded-full -mt-2 shadow">
          Tư vấn
        </span>
      </button>

      <button type="button" aria-label="Lên đầu trang"
        class="w-10 h-10 rounded-full bg-[#4B6CB7] hover:bg-[#1250DC] text-white flex items-center justify-center shadow-md transition cursor-pointer"
        @click="scrollToTop">
        <ArrowUp class="w-5 h-5" />
      </button>
    </div>
  </footer>
</template>
