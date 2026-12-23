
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

// Quản lý danh sách ảnh & ảnh đang xem
const activeIndex = ref(0);

const images = computed(() => {
  if (props.product.images?.length) return props.product.images;
  return props.product.image ? [props.product.image] : [];
});

const displayedThumbnails = computed(() => images.value.slice(0, 4));

const activeImage = computed(() => images.value[activeIndex.value] || '');

const prevImage = () => {
  activeIndex.value = activeIndex.value > 0 ? activeIndex.value - 1 : images.value.length - 1;
};

const nextImage = () => {
  activeIndex.value = activeIndex.value < images.value.length - 1 ? activeIndex.value + 1 : 0;
};

// Quản lý đơn vị tính & số lượng
const units = computed(() => {
  if (props.product.units?.length) return props?.product?.units;
  return props.product.unit ? [{ name: props.product.unit, price: props.product.salePrice }] : [];
});

const selectedUnit = ref(units.value[0]?.name || '');
const quantity = ref(1);

watch(
  () => props.product,
  () => {
    activeIndex.value = 0;
    selectedUnit.value = units.value[0]?.name || '';
    quantity.value = 1;
  }
);

const selectedUnitObj = computed(() =>
  units.value.find((u) => u.name === selectedUnit.value)
);

const handleAddToCart = () => {
  emit('add-to-cart', {
    product: props.product,
    unit: selectedUnit.value,
    quantity: quantity.value,
  });
};
</script>

<template>
  <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-4 md:p-6">
    <!-- Bố cục 2 cột (Trái: Hình ảnh | Phải: Thông tin & Mua hàng) -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 lg:gap-8">
      
      <!-- ================= CỘT TRÁI: GALLERY ẢNH & CAM KẾT ================= -->
      <div class="lg:col-span-5 flex flex-col">
        <!-- Ảnh chính -->
        <div class="relative border border-gray-100 rounded-xl overflow-hidden bg-white flex items-center justify-center aspect-square">
          <img
            :src="activeImage"
            :alt="product.name"
            class="w-full h-full object-contain transition duration-300"
          />

          <!-- Nút chuyển ảnh trái/phải -->
          <button
            v-if="images.length > 1"
            type="button"
            @click="prevImage"
            class="absolute left-2 top-1/2 -translate-y-1/2 w-8 h-8 rounded-full bg-white/90 shadow border border-gray-200 flex items-center justify-center text-gray-600 hover:bg-blue-600 hover:text-white transition"
          >
            <ChevronLeft class="w-4 h-4" />
          </button>
          <button
            v-if="images.length > 1"
            type="button"
            @click="nextImage"
            class="absolute right-2 top-1/2 -translate-y-1/2 w-8 h-8 rounded-full bg-white/90 shadow border border-gray-200 flex items-center justify-center text-gray-600 hover:bg-blue-600 hover:text-white transition"
          >
            <ChevronRight class="w-4 h-4" />
          </button>
        </div>

        <!-- Danh sách ảnh thu nhỏ (Thumbnails) -->
        <div class="grid grid-cols-5 gap-2 mt-3">
          <button
            v-for="(img, index) in displayedThumbnails"
            :key="index"
            type="button"
            @click="activeIndex = index"
            class="border rounded-lg p-1 aspect-square overflow-hidden flex items-center justify-center bg-white transition"
            :class="activeIndex === index ? 'border-blue-600 ring-1 ring-blue-600' : 'border-gray-200 hover:border-blue-400'"
          >
            <img :src="img" :alt="`${product.name} ${index + 1}`" class="w-full h-full object-contain" />
          </button>

          <!-- Ô "Xem thêm ảnh" nếu có nhiều hơn 4 ảnh -->
          <button
            v-if="images.length > 4"
            type="button"
            @click="$emit('open-gallery', images)"
            class="border border-gray-200 hover:border-blue-400 rounded-lg p-1 aspect-square flex flex-col items-center justify-center bg-gray-50 text-gray-600 text-[11px] leading-tight text-center transition"
          >
            <Images class="w-4 h-4 mb-0.5 text-gray-500" />
            <span>Xem thêm</span>
            <span class="font-medium">{{ images.length - 4 }} ảnh</span>
          </button>
        </div>

        <p class="text-center text-xs text-gray-400 mt-2.5">
          Mẫu mã sản phẩm có thể thay đổi theo lô hàng
        </p>

        <!-- 3 Cam kết dưới ảnh -->
        <div class="grid grid-cols-3 gap-2 pt-3 mt-3 border-t border-gray-100 text-xs">
          <div class="flex items-start gap-1.5">
            <RefreshCw class="w-4 h-4 text-blue-600 shrink-0 mt-0.5" />
            <div>
              <div class="font-semibold text-gray-800">Đổi trả trong 30 ngày</div>
              <div class="text-[11px] text-gray-500">kể từ ngày mua hàng</div>
            </div>
          </div>

          <div class="flex items-start gap-1.5">
            <ShieldCheck class="w-4 h-4 text-blue-600 shrink-0 mt-0.5" />
            <div>
              <div class="font-semibold text-gray-800">Miễn phí 100%</div>
              <div class="text-[11px] text-gray-500">đổi thuốc</div>
            </div>
          </div>

          <div class="flex items-start gap-1.5">
            <Truck class="w-4 h-4 text-blue-600 shrink-0 mt-0.5" />
            <div>
              <div class="font-semibold text-gray-800">Miễn phí vận chuyển</div>
              <div class="text-[11px] text-gray-500">theo chính sách giao hàng</div>
            </div>
          </div>
        </div>
      </div>

      <!-- ================= CỘT PHẢI: THÔNG TIN & MUA HÀNG ================= -->
      <div class="lg:col-span-7 flex flex-col">
        <!-- Xuất xứ & Thương hiệu -->
        <div class="flex flex-wrap items-center gap-2 text-xs md:text-sm mb-1.5">
          <span v-if="product.origin" class="inline-flex items-center gap-1 bg-gray-100 px-2 py-0.5 rounded font-medium text-gray-700">
            <span v-if="product.flag">{{ product.flag }}</span>
            <span>{{ product.origin }}</span>
          </span>
          <span v-if="product.brand" class="text-gray-600">
            Thương hiệu:
            <a href="#" @click.prevent="$emit('filter-brand', product.brand)" class="text-blue-600 font-medium hover:underline">
              {{ product.brand }}
            </a>
          </span>
        </div>

        <!-- Tên sản phẩm -->
        <h1 class="text-lg md:text-2xl font-bold text-gray-900 leading-snug">
          {{ product.name }}
        </h1>

        <!-- Mã SP - Đánh giá - Bình luận -->
        <div class="flex flex-wrap items-center gap-2 text-xs md:text-sm text-gray-500 mt-2">
          <span v-if="product.sku">{{ product.sku }}</span>
          <span v-if="product.rating">•</span>
          <span v-if="product.rating" class="inline-flex items-center gap-1 font-medium text-gray-800">
            {{ product.rating }}
            <Star class="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
          </span>
          <span v-if="product.reviewCount">•</span>
          <button
            v-if="product.reviewCount"
            type="button"
            @click="$emit('scroll-to-reviews')"
            class="text-blue-600 hover:underline"
          >
            {{ product.reviewCount }} đánh giá
          </button>
          <span v-if="product.commentCount">•</span>
          <button
            v-if="product.commentCount"
            type="button"
            @click="$emit('scroll-to-comments')"
            class="text-blue-600 hover:underline"
          >
            {{ product.commentCount }} bình luận
          </button>
        </div>

        <!-- Giá bán -->
        <div class="mt-3 flex items-baseline gap-2">
          <span class="text-2xl md:text-3xl font-bold text-blue-600">
            {{ selectedUnitObj?.price || product.salePrice }}
          </span>
          <span class="text-base md:text-lg font-medium text-blue-600">
            / {{ selectedUnitObj?.name || product.unit }}
          </span>
          <span
            v-if="selectedUnitObj?.originalPrice || product.originalPrice"
            class="text-sm text-gray-400 line-through ml-1"
          >
            {{ selectedUnitObj?.originalPrice || product.originalPrice }}
          </span>
        </div>

        <!-- Chọn đơn vị tính -->
        <div v-if="units?.length" class="mt-4 flex items-center gap-4">
          <span class="text-sm text-gray-600 w-28 shrink-0">Chọn đơn vị tính</span>
          <div class="flex flex-wrap gap-2">
            <button
              v-for="u in units"
              :key="u.name"
              type="button"
              @click="selectedUnit = u.name"
              class="relative px-4 py-1.5 rounded-full text-sm font-medium border transition overflow-hidden"
              :class="
                selectedUnit === u.name
                  ? 'border-blue-600 text-blue-600 bg-blue-50/40 font-semibold'
                  : 'border-gray-300 text-gray-700 hover:border-blue-400'
              "
            >
              {{ u.name }}
              <!-- Dấu tick góc phải khi được chọn -->
              <span
                v-if="selectedUnit === u.name"
                class="absolute top-0 right-0 w-3.5 h-3.5 bg-blue-600 text-white flex items-center justify-center rounded-bl-md"
              >
                <Check class="w-2.5 h-2.5 stroke-[3]" />
              </span>
            </button>
          </div>
        </div>

        <!-- Chọn số lượng -->
        <div class="mt-4 flex items-center gap-4">
          <span class="text-sm text-gray-600 w-28 shrink-0">Chọn số lượng</span>
          <div class="inline-flex items-center border border-gray-300 rounded-full overflow-hidden">
            <button
              type="button"
              @click="quantity > 1 && quantity--"
              :disabled="quantity <= 1"
              class="w-8 h-8 flex items-center justify-center text-gray-600 hover:bg-gray-100 disabled:opacity-40 transition"
            >
              <Minus class="w-3.5 h-3.5" />
            </button>
            <input
              v-model.number="quantity"
              type="number"
              min="1"
              class="w-10 text-center text-sm font-semibold text-gray-800 border-x border-gray-200 focus:outline-none [appearance:textfield] [&::-webkit-outer-spin-button]:appearance-none [&::-webkit-inner-spin-button]:appearance-none"
            />
            <button
              type="button"
              @click="quantity++"
              class="w-8 h-8 flex items-center justify-center text-gray-600 hover:bg-gray-100 transition"
            >
              <Plus class="w-3.5 h-3.5" />
            </button>
          </div>
        </div>

        <!-- 2 Nút hành động chính (Frappe UI Button) -->
        <div class="mt-5 grid grid-cols-1 sm:grid-cols-2 gap-3">
          <Button
            variant="solid"
            theme="blue"
            size="lg"
            class="w-full !h-11 !rounded-full !bg-blue-600 hover:!bg-blue-700 !text-white font-semibold text-base shadow-sm"
            @click="handleAddToCart"
          >
            Chọn mua
          </Button>

          <Button
            variant="subtle"
            theme="blue"
            size="lg"
            class="w-full !h-11 !rounded-full !bg-blue-50 hover:!bg-blue-100 !text-blue-600 font-semibold text-base"
            @click="$emit('find-pharmacy', product)"
          >
            Tìm nhà thuốc
          </Button>
        </div>

        <!-- Mô tả ngắn -->
        <p v-if="product.shortDescription" class="mt-4 text-sm text-gray-700 leading-relaxed">
          {{ product.shortDescription }}
        </p>

        <!-- Bảng thông số kỹ thuật -->
        <div class="mt-4 pt-4 border-t border-gray-100 space-y-2.5 text-sm">
          <div v-if="product.officialName" class="grid grid-cols-12 gap-2">
            <span class="col-span-4 sm:col-span-3 text-gray-500">Tên chính hãng</span>
            <span class="col-span-8 sm:col-span-9 font-medium text-gray-800">
              {{ product.officialName }}
            </span>
          </div>

          <div v-if="product.registrationNumber" class="grid grid-cols-12 gap-2">
            <span class="col-span-4 sm:col-span-3 text-gray-500">Số đăng ký</span>
            <div class="col-span-8 sm:col-span-9">
              <div class="font-medium text-gray-800">{{ product.registrationNumber }}</div>
              <button
                type="button"
                @click="$emit('view-certificate', product)"
                class="text-blue-600 text-xs hover:underline mt-0.5"
              >
                Xem giấy công bố sản phẩm
              </button>
            </div>
          </div>

          <div v-if="product.ingredients" class="grid grid-cols-12 gap-2">
            <span class="col-span-4 sm:col-span-3 text-gray-500">Thành phần</span>
            <div class="col-span-8 sm:col-span-9">
              <div class="text-gray-800 line-clamp-2">{{ product.ingredients }}</div>
              <button
                type="button"
                @click="$emit('view-ingredients', product)"
                class="text-blue-600 text-xs hover:underline mt-0.5"
              >
                Xem bảng thành phần
              </button>
            </div>
          </div>
        </div>

        <!-- Nút Xem tất cả thông tin -->
        <div class="mt-4 flex justify-center">
          <button
            type="button"
            @click="$emit('view-all-info', product)"
            class="inline-flex items-center gap-1 text-sm font-medium text-blue-600 hover:underline"
          >
            <ChevronsDown class="w-4 h-4" />
            <span>Xem tất cả thông tin</span>
          </button>
        </div>

      </div>
    </div>
  </div>
</template>


