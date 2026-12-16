import { createRouter, createWebHistory } from 'vue-router'
import type { RouteRecordRaw } from 'vue-router'

const routes: RouteRecordRaw[] = [
  {
    path: '/',
    name: 'Home',
    component: () => import('@/pages/public/HomePage.vue'),
  },

  {
    path: '/product-list',
    name: 'Product',
    component: () => import('@/pages/public/ProductList.vue'),
  },

  {
    path: '/detail',
    name: 'detail',
    component: () => import('@/pages/public/ProductDetails.vue'),
  },

  {
    path: '/article',
    name: 'article',
    component: () => import('@/pages/public/ArticlePage.vue'),
  },

  {
    path: '/article-detail',
    name: 'article-detail',
    component: () => import('@/pages/public/ArticlePage.vue'),
  },
  
  {
        path: '/admin/product', // Tự động nối thành /admin/product (không có dấu / ở đầu)
        meta: { layout: 'admin' },
        name: 'admin-product',
        component: () => import('@/pages/Dashboard.vue'),
      },
      {
        path: '/admin/article',
        name: 'admin-article',
        meta: { layout: 'admin' },
        component: () => import('@/pages/Article.vue'),
      },
      {
        path: '/admin/users',
        name: 'admin-users',
        meta: { layout: 'admin' },
        component: () => import('@/pages/Leaves.vue'),
      },
      {
        path: '/admin/orders',
        name: 'admin-orders',
        meta: { layout: 'admin' },
        component: () => import('@/pages/Orders.vue'),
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
