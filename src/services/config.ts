import axios, { type AxiosError, type AxiosResponse, type InternalAxiosRequestConfig } from 'axios'

const axiosClient = axios.create({
  baseURL: import.meta.env.VITE_API_BASE_URL || 'https://example.com',
  timeout: 10000,
  headers: {
    'Content-Type': 'application/json',
  },
})

axiosClient.interceptors.request.use(
  (config: InternalAxiosRequestConfig) => {
    const token = localStorage.getItem('access_token')  || ''

    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }

    return config
  },
  (error: AxiosError) => Promise.reject(error),
)

axiosClient.interceptors.response.use(
  (response: AxiosResponse) => response.data,
  (error: AxiosError & { response?: { status: number } }) => {
    if (error.response?.status === 401) {
      console.warn('Token hết hạn hoặc không hợp lệ!')
      localStorage.removeItem('access_token')
      window.location.href = '/'
    }

    return Promise.reject(error)
  },
)

export default axiosClient
