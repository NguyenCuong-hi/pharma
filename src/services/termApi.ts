import axiosClient from './config'

export interface TermPayload {
  termId?: string
  name: string
  slug: string
  termGroup: string
  taxonomy: string
  description: string
  parent: string
}

export interface ApiResponse {
  code?: number
  message?: string
  [key: string]: unknown
}

const termApi = {
  getProduct() {
    return axiosClient.get<unknown>('/users/profile')
  },

  createTerm(body: TermPayload) {
    return axiosClient.post<ApiResponse>('/api/v1/term/create', body)
  },

  updateProfile(data: Record<string, unknown>) {
    return axiosClient.put<ApiResponse>('/users/profile', data)
  },

  getAllUsers(params: Record<string, string | number | boolean | undefined>) {
    return axiosClient.get<unknown[]>('/users', { params })
  },
}

export default termApi
