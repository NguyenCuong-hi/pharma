import { createRouter, createWebHistory } from 'vue-router'
import type { RouteRecordRaw } from 'vue-router'

const routes: RouteRecordRaw[] = [
  {
    path: '/',
    name: 'Home',
    component: () => import('@/pages/public/HomePage.vue'),
  },

  {
    path: '/san-pham',
    name: 'Product',
    component: () => import('@/pages/public/ProductList.vue'),
  },

  {
    path: '/san-pham/chi-tiet',
    name: 'detail',
    component: () => import('@/pages/public/ProductDetails.vue'),
  },

  {
    path: '/bai-viet',
    name: 'article',
    component: () => import('@/pages/public/ArticlePage.vue'),
  },

  {
    path: '/bai-viet/chi-tiet',
    name: 'article-detail',
    component: () => import('@/pages/public/ArticleDetailPage.vue'),
  },
  {
    path: '/bai-viet/:postName',
    name: 'article-detail-post-name',
    component: () => import('@/pages/public/ArticleDetailPage.vue'),
  },

  {
    path: '/admin/product',
    meta: { layout: 'admin' },
    name: 'Quản lý sản phẩm',
    component: () => import('@/pages/Dashboard.vue'),
  },

  {
    path: '/admin/product/category',
    meta: { layout: 'admin' },
    name: 'Danh mục sản phẩm',
    component: () => import('@/pages/product/ProductCategoryManage.vue'),
  },

  {
    path: '/admin/products',
    meta: { layout: 'admin' },
    name: 'Sản phẩm',
    component: () => import('@/pages/product/ProductManage.vue'),
  },

  {
    path: '/admin/product/publish',
    meta: { layout: 'admin' },
    name: 'Đăng sản phẩm',
    component: () => import('@/pages/product/ProductDetailsManage.vue'),
  },
  {
    path: '/admin/product/publish/:id',
    meta: { layout: 'admin' },
    name: 'Chi tiết thông tin sản phẩm',
    component: () => import('@/pages/product/ProductDetailsManage.vue'),
  },
  {
    path: '/admin/article',
    name: 'Quản lý bài đăng',
    meta: { layout: 'admin' },
    component: () => import('@/pages/article/ArticleManage.vue'),
  },

  {
    path: '/admin/article/:id',
    name: 'Chỉnh sửa bài viết',
    meta: { layout: 'admin' },
    component: () => import('@/pages/article/ArticleDetailsManage.vue'),
  },
  {
    path: '/admin/article/category',
    name: 'Quản lý chuyên mục',
    meta: { layout: 'admin' },
    component: () => import('@/pages/article/ArticleCategoryManage.vue'),
  },
  {
    path: '/admin/article/create',
    name: 'Bài viết mới',
    meta: { layout: 'admin' },
    component: () => import('@/pages/article/ArticleDetailsManage.vue'),
  },

  {
    path: '/admin/article/comment',
    name: 'Bình luận',
    meta: { layout: 'admin' },
    component: () => import('@/pages/article/ArticleCommentManage.vue'),
  },
  {
    path: '/admin/setting/files',
    name: 'Quản lý tệp tin',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Leaves.vue'),
  },

  {
    path: '/admin/payroll',
    name: 'Quản lý lương',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Payroll.vue'),
  },

  {
    path: '/admin/recruiment',
    name: 'Quản lý tuyển dụng',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Recruitment.vue'),
  },
  {
    path: '/admin/orders',
    name: 'Quản lý đơn hàng',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Orders.vue'),
  },

  {
    path: '/admin/setting',
    name: 'Cấu hình cài đặt',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Settings.vue'),
  },
]

// Support both standalone Vite dev mode (/) and Frappe production (/frontend)
const historyBase =
  typeof window !== 'undefined' &&
  window.location.pathname.startsWith('/frontend')
    ? '/frontend'
    : '/'

const router = createRouter({
  history: createWebHistory(historyBase),
  routes,
})

export default router
