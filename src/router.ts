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
    path: '/admin/product',
    meta: { layout: 'admin' },
    name: 'Quản lý sản phẩm',
    component: () => import('@/pages/Dashboard.vue'),
  },
  {
    path: '/admin/article',
    name: 'Quản lý bài đăng',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Article.vue'),
  },
  {
    path: '/admin/users',
    name: 'Quản lý người dùng',
    meta: { layout: 'admin' },
    component: () => import('@/pages/Employees.vue'),
  },
    {
    path: '/admin/leaves',
    name: 'Quản lý nghỉ việc',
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
