import axiosClient from './config'

export interface UserProfile {
  [key: string]: unknown
}

export interface PaginationParams {
  page?: number
  limit?: number
  [key: string]: string | number | boolean | undefined
}

const userApi = {
  getProfile() {
    return axiosClient.get<UserProfile>('/users/profile')
  },

  updateProfile(data: UserProfile) {
    return axiosClient.put<UserProfile>('/users/profile', data)
  },

  getAllUsers(params: PaginationParams) {
    return axiosClient.get<UserProfile[]>('/users', { params })
  },
}

export default userApi
