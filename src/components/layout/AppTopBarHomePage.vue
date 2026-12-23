<template>
  <header class="w-full top-0 z-50 shadow-sm">
    <div class="bg-green-700 text-white">
      <div class="max-w-7xl mx-auto px-4 pt-3">

        <!-- 1.2. Hàng chính: Nút Menu Mobile + Logo + Search Bar + User/Cart -->
        <div class="flex flex-wrap md:flex-nowrap items-center justify-between gap-3 py-6">

          <!-- Cụm Trái: Hamburger Menu (Mobile) & Logo -->
          <div class="flex items-center gap-3">
            <button @click="isDrawerOpen = true" class="lg:hidden p-1.5 rounded-lg hover:bg-blue-700 focus:outline-none"
              aria-label="Mở menu">
              <Menu class="w-6 h-6" />
            </button>

            <!-- Logo -->
            <a href="#" class="flex items-center gap-2.5 shrink-0">
              <div class="flex items-end gap-1 h-7">
                <span class="w-1.5 h-4 bg-[#2E7D32] rounded-sm"></span>
                <span class="w-1.5 h-6 bg-[#F9A825] rounded-sm"></span>
                <span class="w-1.5 h-7 bg-[#00AEEF] rounded-sm"></span>
              </div>
              <div class="leading-tight">
                <div class="text-[10px] sm:text-xs font-semibold tracking-wider text-blue-100">Nhà thuốc gia đình</div>
                <div class="text-base sm:text-xl font-bold tracking-wide text-white">OCON BABY</div>
              </div>
            </a>
          </div>

          <!-- Cụm Giữa: Thanh tìm kiếm -->
          <div class="order-3 md:order-2 w-full md:flex-1 md:max-w-2xl md:mx-4">
            <form @submit.prevent="handleSearch"
              class="relative flex items-center w-full bg-white rounded-full px-4 py-2 sm:py-2.5 shadow-inner">
              <input v-model="searchQuery" type="text" placeholder="Tìm tên thuốc, bệnh lý, thực phẩm chức năng..."
                class="w-full text-gray-700 text-sm bg-transparent border-none outline-none focus:outline-none focus:ring-0 pr-16" />
              <div class="absolute right-2 flex items-center gap-1.5">
                <button type="button" title="Tìm kiếm bằng hình ảnh"
                  class="p-1.5 text-[#1750B9] hover:bg-blue-50 rounded-full transition">
                  <ScanLine class="w-5 h-5" />
                </button>
                <button type="submit" title="Tìm kiếm"
                  class="p-1.5 bg-[#E8F1FF] text-[#1750B9] hover:bg-blue-200 rounded-full transition">
                  <Search class="w-4 h-4" />
                </button>
              </div>
            </form>

            <!-- Từ khóa gợi ý -->
            <div
              class="flex items-center gap-3 sm:gap-4 mt-2 overflow-x-auto no-scrollbar text-xs text-blue-100 whitespace-nowrap pb-0.5">
              <a v-for="keyword in suggestedKeywords" :key="keyword" href="#" @click.prevent="searchQuery = keyword"
                class="hover:text-white transition">
                {{ keyword }}
              </a>
            </div>
          </div>

          <!-- Cụm Phải: Đăng nhập & Giỏ hàng -->
          <div class="order-2 md:order-3 flex items-center gap-2 sm:gap-3 shrink-0">
            <a href="#"
              class="flex items-center gap-2 px-2.5 py-2 rounded-full hover:bg-blue-700/60 transition text-sm font-medium">
              <User class="w-5 h-5" />
              <span class="hidden sm:inline">Đăng nhập</span>
            </a>
            <Button variant="ghost"
              class="group relative !bg-green-900 hover:!bg-white !text-white hover:!text-green-900 !px-4 !py-2 !h-auto !rounded-full transition text-sm font-medium"
              @click="openCart">
              <div class="flex items-center gap-2">
                <div class="relative flex items-center">
                  <ShoppingCart class="w-5 h-5" />
                  <span v-if="cartCount > 0"
                    class="absolute -top-2 -right-2 bg-[#F9A825] text-gray-900 text-[10px] font-bold w-4 h-4 flex items-center justify-center rounded-full">
                    {{ cartCount }}
                  </span>
                </div>
                <span class="hidden sm:inline whitespace-nowrap">Giỏ hàng</span>
              </div>
            </Button>
          </div>

        </div>
      </div>
    </div>

    <!-- PHẦN 2: THANH ĐIỀU HƯỚNG DANH MỤC (DESKTOP) -->
    <nav class="hidden lg:block bg-white border-b border-gray-200 text-gray-800">
      <div class="max-w-7xl mx-auto px-4">
        <ul class="flex items-center justify-between text-sm font-medium">
          <li v-for="item in navItems" :key="item.name">
            <a :href="item.href" @click="activeNav = item.name" :class="[
              'flex items-center gap-1 py-3.5 border-b-2 transition',
              activeNav === item.name
                ? 'border-[#1750B9] text-[#1750B9] font-semibold'
                : 'border-transparent hover:border-[#1750B9] hover:text-[#1750B9]'
            ]">
              <span>{{ item.name }}</span>
              <ChevronDown v-if="item.hasDropdown"
                :class="['w-4 h-4', activeNav === item.name ? 'text-[#1750B9]' : 'text-gray-500']" />
            </a>
          </li>
        </ul>
      </div>
    </nav>

    <!-- PHẦN 3: MENU DRAWER CHO MOBILE & TABLET (Có hiệu ứng Transition) -->
    <Transition name="fade">
      <div v-if="isDrawerOpen" class="fixed inset-0 z-50 lg:hidden">
        <!-- Lớp nền tối mờ -->
        <div @click="isDrawerOpen = false" class="fixed inset-0 bg-black/50"></div>

        <!-- Nội dung Menu trượt -->
        <div
          class="relative w-72 max-w-[80vw] h-full bg-white shadow-xl flex flex-col justify-between overflow-y-auto z-10">
          <div>
            <!-- Header của Drawer -->
            <div class="bg-[#1750B9] text-white p-4 flex items-center justify-between">
              <span class="font-bold text-base">DANH MỤC SẢN PHẨM</span>
              <button @click="isDrawerOpen = false" class="p-1 rounded-lg hover:bg-blue-700">
                <X class="w-6 h-6" />
              </button>
            </div>

            <!-- Danh sách danh mục Mobile -->
            <ul class="divide-y divide-gray-100 text-sm font-medium text-gray-800">
              <li v-for="item in navItems" :key="item.name">
                <a :href="item.href" @click="selectMobileNav(item.name)" :class="[
                  'flex items-center justify-between px-4 py-3.5 transition',
                  activeNav === item.name ? 'text-[#1750B9] bg-blue-50/60 font-semibold' : 'hover:bg-blue-50'
                ]">
                  <span>{{ item.name }}</span>
                  <ChevronRight v-if="item.hasDropdown"
                    :class="['w-4 h-4', activeNav === item.name ? 'text-[#1750B9]' : 'text-gray-400']" />
                </a>
              </li>
            </ul>
          </div>

          <!-- Footer của Drawer -->
          <div class="p-4 bg-gray-50 border-t border-gray-200 space-y-3 text-sm">
            <a href="tel:18006928" class="flex items-center gap-2 text-[#1750B9] font-semibold">
              <PhoneCall class="w-4 h-4" />
              <span>Tư vấn ngay: 1800 6928</span>
            </a>
            <a href="#" class="flex items-center gap-2 text-gray-600">
              <Smartphone class="w-4 h-4" />
              <span>Tải ứng dụng Long Châu</span>
            </a>
          </div>
        </div>
      </div>
    </Transition>
  </header>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import {
  Smartphone, PhoneCall, Menu, ScanLine, Search,
  User, ShoppingCart, ChevronDown, ChevronRight, X
} from 'lucide-vue-next'

import { Button } from 'frappe-ui'


// Trạng thái đóng/mở menu mobile
const isDrawerOpen = ref(false)

// Trạng thái tìm kiếm & giỏ hàng
const searchQuery = ref('')
const cartCount = ref(2)

// Danh mục đang được chọn (mặc định giống trong ảnh)
const activeNav = ref('Thiết bị y tế')

// Dữ liệu từ khóa gợi ý
const suggestedKeywords = [
  'Canxi', 'Omega 3', 'Kẽm', 'Sắt', 'Kem chống nắng',
  'Thuốc nhỏ mắt', 'Sữa rửa mặt', 'Men vi sinh', 'Vitamin C'
]

// Dữ liệu thanh điều hướng
const navItems = [
  { name: 'Thực phẩm chức năng', href: '#', hasDropdown: true },
  { name: 'Dược mỹ phẩm', href: '#', hasDropdown: true },
  { name: 'Thuốc', href: '#', hasDropdown: true },
  { name: 'Chăm sóc cá nhân', href: '#', hasDropdown: true },
  { name: 'Thiết bị y tế', href: '#', hasDropdown: true },
  { name: 'Tiêm chủng', href: '#', hasDropdown: false },
  { name: 'Bệnh & Góc sức khỏe', href: '#', hasDropdown: true },
  { name: 'Hệ thống nhà thuốc', href: '#', hasDropdown: false },
]

const handleSearch = () => {
  if (!searchQuery.value.trim()) return
  console.log('Đang tìm kiếm:', searchQuery.value)
}

const selectMobileNav = (name: string) => {
  activeNav.value = name
  isDrawerOpen.value = false
}

const openCart = () => {
  console.log('Open cart')
}
</script>

<style scoped>
/* Ẩn thanh cuộn ngang cho danh sách từ khóa trên mobile */
.no-scrollbar::-webkit-scrollbar {
  display: none;
}

.no-scrollbar {
  -ms-overflow-style: none;
  scrollbar-width: none;
}

/* Hiệu ứng mượt mà khi mở/đóng Drawer */
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.25s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
