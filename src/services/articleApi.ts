import axiosClient from './config'
import { ProductPayload } from './productApi'
import { ApiResponse, SearchPayload } from './termApi'

export interface ArticlePayload {
  [key: string]: unknown
}

const articleApi = {
  getArticle() {
    return axiosClient.get<ArticlePayload>('/users/profile')
  },

  create(body: ProductPayload) {
    return axiosClient.post<ApiResponse>('/api/v1/post/create', body)
  },

  searchPage(searchDto: SearchPayload){
    return axiosClient.get<ApiResponse>('/api/v1/article/page', {params: searchDto})
  },

  updateProfile(data: ArticlePayload) {
    return axiosClient.put<ArticlePayload>('/users/profile', data)
  },

  getAllUsers(params: Record<string, string | number | boolean | undefined>) {
    return axiosClient.get<ArticlePayload[]>('/users', { params })
  },

  getListUserCommentByPostId (id: number){
    return axiosClient.get<any[]>(`/api/v1/article/${id}`)
  }
}

export default articleApi
