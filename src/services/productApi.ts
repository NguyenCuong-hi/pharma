import axiosClient from './config'

export interface ProductPayload {
  [key: string]: unknown
}

const productApi = {
  getProduct() {
    return axiosClient.get<ProductPayload>('/users/profile')
  },

  updateProfile(data: ProductPayload) {
    return axiosClient.put<ProductPayload>('/users/profile', data)
  },

  getAllUsers(params: Record<string, string | number | boolean | undefined>) {
    return axiosClient.get<ProductPayload[]>('/users', { params })
  },
}

export default productApi
