<script setup lang="ts">
import AppTopBarHomePage from '../../components/layout/AppTopBarHomePage.vue'
import AppFooter from '../../components/layout/AppFooter.vue'
import { onMounted, onUnmounted, ref } from 'vue'

import {
  ChevronLeft,
  ChevronRight,
  Pill,
  MessageSquareHeart,
  ClipboardList,
  ShieldCheck,
  Sparkles,
  HeartPulse,
  Baby,
  Stethoscope,
  Syringe,
  ArrowRight,
} from 'lucide-vue-next'
import FlashSaleSection from '../../components/layout/FlashSaleSection.vue'
import TopSaleSection from '../../components/layout/TopSaleSection.vue'
import ArticleBodySection from '../../components/layout/ArticleBodySection.vue'
import ArticleHeadSection from '../../components/layout/ArticleHeadSection.vue'


const banners = [
  {
    id: 1,
    tag: 'ƯU ĐÃI ĐỘC QUYỀN',
    title: 'Chăm sóc sức khỏe chủ động cho cả gia đình',
    subtitle: 'Giảm đến 30% các dòng Vitamin & Khoáng chất nhập khẩu chính hãng.',
    cta: 'Mua ngay',
    bgClass: 'from-green-800 via-green-700 to-emerald-600',
  },
  {
    id: 2,
    tag: 'DƯỢC SĨ TƯ VẤN 24/7',
    title: 'Gửi đơn thuốc nhanh - Giao hàng tận nơi trong 2 giờ',
    subtitle: 'Đội ngũ dược sĩ chuyên môn cao luôn sẵn sàng hỗ trợ miễn phí.',
    cta: 'Gửi đơn ngay',
    bgClass: 'from-[#1250DC] via-blue-600 to-cyan-600',
  },
  {
    id: 3,
    tag: 'TIÊM CHỦNG AN TOÀN',
    title: 'Đặt lịch tiêm vắc xin trực tuyến không cần chờ đợi',
    subtitle: 'Đầy đủ các loại vắc xin thế hệ mới cho trẻ em và người lớn.',
    cta: 'Đặt lịch tiêm',
    bgClass: 'from-teal-800 via-teal-700 to-emerald-600',
  },
]

const currentSlide = ref(0)
let slideTimer = null

const nextSlide = () => {
  currentSlide.value = (currentSlide.value + 1) % banners.length
}

const prevSlide = () => {
  currentSlide.value = (currentSlide.value - 1 + banners.length) % banners.length
}

const startAutoSlide = () => {
  slideTimer = setInterval(nextSlide, 4000)
}

const stopAutoSlide = () => {
  if (slideTimer) clearInterval(slideTimer)
}

onMounted(() => startAutoSlide())
onUnmounted(() => stopAutoSlide())

// --- 2. DỮ LIỆU DANH MỤC SẢN PHẨM NỔI BẬT (Cột bên phải Slide) ---
const featuredCategories = [
  { name: 'Vitamin & Khoáng chất', count: '120+ sản phẩm', icon: Sparkles, color: 'text-amber-600 bg-amber-50' },
  { name: 'Tim mạch - Huyết áp', count: '85+ sản phẩm', icon: HeartPulse, color: 'text-rose-600 bg-rose-50' },
  { name: 'Chăm sóc Mẹ & Bé', count: '200+ sản phẩm', icon: Baby, color: 'text-sky-600 bg-sky-50' },
  { name: 'Thiết bị y tế gia đình', count: '60+ sản phẩm', icon: Stethoscope, color: 'text-emerald-600 bg-emerald-50' },
  { name: 'Vắc xin & Tiêm chủng', count: '30+ gói tiêm', icon: Syringe, color: 'text-indigo-600 bg-indigo-50' },
]

// --- 3. DỮ LIỆU HÀNG DANH MỤC TIỆN ÍCH NHANH ---
const quickActions = [
  {
    title: 'Cần mua thuốc',
    desc: 'Chụp ảnh đơn thuốc hoặc nhập tên thuốc cần tìm',
    icon: Pill,
    iconBg: 'bg-green-100 text-green-800',
    route: '/mua-thuoc',
  },
  {
    title: 'Tư vấn với dược sĩ',
    desc: 'Hỗ trợ giải đáp triệu chứng & liều dùng 24/7',
    icon: MessageSquareHeart,
    iconBg: 'bg-blue-100 text-[#1250DC]',
    route: '/tu-van',
  },
  {
    title: 'Đơn của tôi',
    desc: 'Theo dõi trạng thái giao hàng & lịch sử mua',
    icon: ClipboardList,
    iconBg: 'bg-amber-100 text-amber-700',
    route: '/don-hang',
  },
  {
    title: 'Tra thuốc chính hãng',
    desc: 'Kiểm tra số đăng ký, nguồn gốc & dược chất',
    icon: ShieldCheck,
    iconBg: 'bg-teal-100 text-teal-800',
    route: '/tra-cuu-thuoc',
  },
]

</script>

<template>

<div class="min-h-screen flex flex-col bg-gray-50">
    <!-- Header -->
    <AppTopBarHomePage />

    <!-- Nội dung chính -->
    <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 space-y-6">
      
      <!-- KHỐI 1 & 2: Grid 2 cột (Trái: Slide tự trượt | Phải: Danh mục sản phẩm nổi bật) -->
      <section class="grid grid-cols-1 lg:grid-cols-12 gap-5">
        
        <!-- Cột trái (8 phần): Slide tự trượt -->
        <div
          class="lg:col-span-8 relative rounded-2xl overflow-hidden shadow-sm min-h-[260px] sm:min-h-[320px] group"
          @mouseenter="stopAutoSlide"
          @mouseleave="startAutoSlide"
        >
          <div
            v-for="(slide, index) in banners"
            :key="slide.id"
            v-show="currentSlide === index"
            class="w-full h-full bg-gradient-to-r p-6 sm:p-10 flex flex-col justify-between text-white transition-all duration-500"
            :class="slide.bgClass"
          >
            <div class="max-w-lg space-y-3">
              <span class="inline-block bg-white/20 backdrop-blur-sm text-xs font-bold px-3 py-1 rounded-full tracking-wide">
                {{ slide.tag }}
              </span>
              <h2 class="text-2xl sm:text-3xl font-bold leading-tight">
                {{ slide.title }}
              </h2>
              <p class="text-sm sm:text-base text-white/90 leading-relaxed">
                {{ slide.subtitle }}
              </p>
            </div>

            <div class="pt-4">
              <Button
                variant="solid"
                class="!bg-white hover:!bg-gray-100 !text-gray-900 !font-semibold !px-6 !py-2.5 !h-auto !rounded-full shadow"
              >
                {{ slide.cta }}
              </Button>
            </div>
          </div>

          <!-- Nút điều hướng Trái / Phải -->
          <button
            type="button"
            aria-label="Slide trước"
            class="absolute left-3 top-1/2 -translate-y-1/2 w-9 h-9 rounded-full bg-black/25 hover:bg-black/45 text-white flex items-center justify-center opacity-0 group-hover:opacity-100 transition cursor-pointer"
            @click="prevSlide"
          >
            <ChevronLeft class="w-5 h-5" />
          </button>
          <button
            type="button"
            aria-label="Slide tiếp theo"
            class="absolute right-3 top-1/2 -translate-y-1/2 w-9 h-9 rounded-full bg-black/25 hover:bg-black/45 text-white flex items-center justify-center opacity-0 group-hover:opacity-100 transition cursor-pointer"
            @click="nextSlide"
          >
            <ChevronRight class="w-5 h-5" />
          </button>

          <!-- Dấu chấm chỉ báo trang (Pagination Dots) -->
          <div class="absolute bottom-4 right-6 flex items-center gap-2">
            <button
              v-for="(slide, index) in banners"
              :key="slide.id"
              type="button"
              :aria-label="`Chuyển đến slide ${index + 1}`"
              class="h-2 rounded-full transition-all cursor-pointer"
              :class="currentSlide === index ? 'w-6 bg-white' : 'w-2 bg-white/50 hover:bg-white/80'"
              @click="currentSlide = index"
            />
          </div>
        </div>

        <!-- Cột phải (4 phần): Danh mục sản phẩm nổi bật -->
        <div class="lg:col-span-4 bg-white rounded-2xl p-5 shadow-sm border border-gray-100 flex flex-col justify-between">
          <div>
            <div class="flex items-center justify-between mb-3.5">
              <h3 class="font-bold text-gray-800 text-base">
                Danh mục nổi bật
              </h3>
              <a href="#" class="text-xs font-medium text-green-800 hover:underline flex items-center gap-1">
                Tất cả <ArrowRight class="w-3.5 h-3.5" />
              </a>
            </div>

            <div class="space-y-2">
              <a
                v-for="(cat, idx) in featuredCategories"
                :key="idx"
                href="#"
                class="flex items-center justify-between p-2.5 rounded-xl hover:bg-gray-50 border border-transparent hover:border-gray-200 transition group"
              >
                <div class="flex items-center gap-3">
                  <div
                    class="w-10 h-10 rounded-lg flex items-center justify-center shrink-0"
                    :class="cat.color"
                  >
                    <component :is="cat.icon" class="w-5 h-5" />
                  </div>
                  <div>
                    <div class="text-sm font-semibold text-gray-800 group-hover:text-green-800 transition">
                      {{ cat.name }}
                    </div>
                    <div class="text-xs text-gray-500">
                      {{ cat.count }}
                    </div>
                  </div>
                </div>
                <ChevronRight class="w-4 h-4 text-gray-400 group-hover:text-green-800 group-hover:translate-x-0.5 transition" />
              </a>
            </div>
          </div>
        </div>
      </section>

      <!-- KHỐI 3: Hàng danh mục tiện ích nhanh (4 thẻ ngang) -->
      <section class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <button
          v-for="(action, idx) in quickActions"
          :key="idx"
          type="button"
          class="bg-white p-4 rounded-2xl border border-gray-100 shadow-sm hover:shadow-md hover:border-green-700/30 transition flex items-center gap-4 text-left group cursor-pointer"
        >
          <div
            class="w-12 h-12 rounded-xl flex items-center justify-center shrink-0 group-hover:scale-105 transition"
            :class="action.iconBg"
          >
            <component :is="action.icon" class="w-6 h-6" />
          </div>
          <div class="min-w-0">
            <h4 class="font-bold text-gray-800 text-sm sm:text-base group-hover:text-green-800 transition truncate">
              {{ action.title }}
            </h4>
            <p class="text-xs text-gray-500 line-clamp-2 mt-0.5 leading-relaxed">
              {{ action.desc }}
            </p>
          </div>
        </button>
      </section>

      <FlashSaleSection />

      <TopSaleSection />

      <ArticleHeadSection />

      <div class="sm:flex-row sm:items-center justify-between  mb-4">

          <ArticleBodySection />
        </div>
    </main>

    <!-- Footer -->
    <AppFooter />
  </div>
</template>