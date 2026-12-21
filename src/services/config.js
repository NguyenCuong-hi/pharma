import axios from 'axios'

// 1. Khởi tạo instance với cấu hình mặc định
const axiosClient = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || 'https://example.com', // Khuyên dùng biến môi trường (.env)
  timeout: 10000, // Hủy request nếu quá 10 giây
  headers: {
    'Content-Type': 'application/json',
  },
})

// 2. Request Interceptor: Tự động gắn Bearer Token trước khi gửi đi
axiosClient.interceptors.request.use(
  (config) => {
    // Lấy token từ localStorage (hoặc Pinia/Vuex store tùy dự án)
    const token = localStorage.getItem('access_token')
    
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    
    return config
  },
  (error) => {
    return Promise.reject(error)
  }
)

axiosClient.interceptors.response.use(
  (response) => {
    return response.data
  },
  (error) => {
    if (error.response && error.response.status === 401) {
      console.warn('Token hết hạn hoặc không hợp lệ!')
      localStorage.removeItem('access_token')
      window.location.href = '/'
    }
    
    return Promise.reject(error)
  }
)

export default axiosClient
