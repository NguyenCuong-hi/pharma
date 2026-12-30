<script setup lang="ts">
import { computed, onMounted, ref } from 'vue'
import AppTopBarHomePage from '../../components/layout/AppTopBarHomePage.vue'
import AppFooter from '../../components/layout/AppFooter.vue'
import ProductDetailHeadSection from '../../components/layout/ProductDetailHeadSection.vue'
import { ChevronRight } from 'lucide-vue-next'
import ProductDetailDesSection from '../../components/layout/ProductDetailDesSection.vue'
import ProductDetailRefSection from '../../components/layout/ProductDetailRefSection.vue'
import PurchaseBottomBar from '../../components/layout/PurchaseBottomBar.vue'
import ProductDetailFaqSection from '../../components/layout/ProductDetailFaqSection.vue'
import ProductDetailReviewSection from '../../components/layout/ProductDetailReviewSection.vue'
import ProductDetailQASection from '../../components/layout/ProductDetailQ&ASection.vue'
import productApi from '@/services/productApi'
import { toast } from 'frappe-ui'
import { formatDisplayDate } from '@/utils/dateUtils'
import { useRoute } from 'vue-router'

const route = useRoute()
const postName = computed(() => route.params.postName as string)

// --- DỮ LIỆU MOCKUP CHO TRANG CHI TIẾT SẢN PHẨM ---
const breadcrumbs = ref([
  { label: 'Trang chủ', to: '/' },
  { label: 'Thực phẩm chức năng', to: '/thuc-pham-chuc-nang' },
  { label: 'Vitamin & Khoáng chất', to: '/vitamin-khoang-chat' },
  { label: 'Vitamin tổng hợp', to: '/vitamin-tong-hop' },
])

interface PostData {
  id?: number | null;
  postId?: number;
  postTitle?: string,
  postName?: string,
  postAuthor?: string,
  postDate?: string,
  postExcerpt?: string,
  postContent?: string,
  image?: string,
  meta?: MetaData
}

interface MetaData {
  id?: number | null;
  sku?: string ,
  origin: string,
  flag: string,
  brand: string,
  rating: string,
  reviewCount: string,
  commentCount: string,
  salePrice: string,
  originalPrice: string,
  unit: string,
  images: string[],
  officialName: string,
  registrationNumber: string,
  ingredients: string
}

const isLoading = ref(false)

const productDetail = ref({
  id: '00345416',
  sku: '00345416',
  origin: 'Hoa Kỳ',
  flag: '🇺🇸',
  brand: 'Lab Well',
  postTitle: 'Viên uống bổ sung vitamin và khoáng chất cho cơ thể Multi Vitas Lab Well (60 viên)',
  rating: 4.9,
  reviewCount: 107,
  commentCount: 1126,
  salePrice: '371.000đ',
  originalPrice: null,
  unit: 'Hộp',
  units: [
    { name: 'Hộp', price: '371.000đ', originalPrice: null },
  ],
  images: [
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/00345416_vien_uong_bo_sung_vitamin_va_khoang_chat_lab_well_multi_vitas_60v_listing_images_zip_c7bac5a5d0.jpg',
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/00345416_vien_uong_bo_sung_vitamin_va_khoang_chat_lab_well_multi_vitas_60v_listing_images_zip_2_8009780ea6.jpg',
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/00345416_vien_uong_bo_sung_vitamin_va_khoang_chat_lab_well_multi_vitas_60v_listing_images_zip_3_3c836907a1.jpg',
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/00345416_vien_uong_bo_sung_vitamin_va_khoang_chat_lab_well_multi_vitas_60v_listing_images_zip_4_e04fb5fb7a.jpg',
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/vien_uong_bo_sung_vitamin_va_khoang_chat_multi_vitas_60v_lab_well_00345416_8_b82258b063.png',
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/vien_uong_bo_sung_vitamin_va_khoang_chat_multi_vitas_60v_lab_well_00345416_6_27f4a3bec4.png',
    'https://cdn.nhathuoclongchau.com.vn/unsafe/640x0/filters:quality(90):format(webp)/vien_uong_bo_sung_vitamin_va_khoang_chat_multi_vitas_60v_lab_well_00345416_2_2fb0413283.png',
  ],
  postExcerpt:
    'Multi Vitas bổ sung vitamin và khoáng chất thiết yếu cho cơ thể, giúp nâng cao sức đề kháng, tăng cường sức khỏe.',
  officialName: 'LAB WELL MULTI',
  registrationNumber: '1089/2023/ĐKSP',
  ingredients:
    'Canxi (130mg), Nhân Sâm (30mg), Vitamin E (21.3iu), Vitamin D (400iu), Vitamin A (1700iu), Vitamin K (20mcg), Vitamin C (60mg), Kẽm (15mg)...',
})

// --- CÁC HÀM XỬ LÝ SỰ KIỆN TỪ COMPONENT CON ---
const handleAddToCart = ({ product, unit, quantity }) => {
  console.log('Đã thêm vào giỏ:', {
    ten: product.name,
    donVi: unit,
    soLuong: quantity,
  })
}

const handleFindPharmacy = (product) => {
  console.log('Tìm nhà thuốc còn hàng:', product.sku)
}

const handleOpenGallery = (images) => {
  console.log('Mở popup xem toàn bộ ảnh:', images.length)
}


async function fetchArticleById(productName: any) {
  try {
    if (isLoading.value === true) {
      toast.error('Đang xử lý, vui lòng chờ.')
    }

    const data: any = await productApi.getByProductName(productName);

    productDetail.value = {
      ...data,
      postDate: formatDisplayDate(data.postDate),
      postAuthor: data.postAuthor ? data.postAuthor : 'Người kiểm duyệt'
    }


  } catch (error) {
    console.error('Failed to fetch data:', error)
  }
  finally {
    isLoading.value === false
  }
}

async function fetchDataTopRefProduct() {
  try {
    if (isLoading.value === true) {
      toast.error('Đang xử lý, vui lòng chờ.')
    }

    const data: any = await productApi.getTopRefProduct();

  } catch (error) {
    console.error('Failed to fetch data:', error)
  }
  finally {
    isLoading.value === false
  }
}

onMounted(() => {

  if (postName.value) {
    fetchArticleById(postName.value)
    fetchDataTopRefProduct()
  }
})
</script>

<template>
  <div class="min-h-screen flex flex-col bg-gray-50">
    <!-- Header -->
    <AppTopBarHomePage />

    <!-- Nội dung chính -->
    <main class="flex-1 max-w-7xl w-full mx-auto px-4 py-4 space-y-6">
      <!-- Đường dẫn Breadcrumb -->
      <nav aria-label="Breadcrumb" class="flex flex-wrap items-center gap-1.5 text-xs md:text-sm text-gray-500 my-4">
        <template v-for="(item, index) in breadcrumbs" :key="index">
          <a
            :href="item.to"
            class="text-blue-600 hover:underline transition"
          >
            {{ item.label }}
          </a>
          <ChevronRight
            v-if="index < breadcrumbs.length - 1"
            class="w-3.5 h-3.5 text-gray-400 shrink-0"
          />
        </template>
      </nav>

      <!-- Khối thông tin đầu trang sản phẩm -->
      <ProductDetailHeadSection
        :product="productDetail"
        @add-to-cart="handleAddToCart"
        @find-pharmacy="handleFindPharmacy"
        @open-gallery="handleOpenGallery"
      />

      <ProductDetailDesSection />
      <ProductDetailRefSection />
      <ProductDetailFaqSection />
      <ProductDetailReviewSection />
      <ProductDetailQASection />

      <PurchaseBottomBar />
    </main>

    <!-- Footer -->
    <AppFooter />
  </div>
</template>
