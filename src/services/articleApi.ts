import axiosClient from './config'

export interface ArticlePayload {
  [key: string]: unknown
}

const articleApi = {
  getArticle() {
    return axiosClient.get<ArticlePayload>('/users/profile')
  },

  updateProfile(data: ArticlePayload) {
    return axiosClient.put<ArticlePayload>('/users/profile', data)
  },

  getAllUsers(params: Record<string, string | number | boolean | undefined>) {
    return axiosClient.get<ArticlePayload[]>('/users', { params })
  },
}

export default articleApi
