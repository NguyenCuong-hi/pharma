import axiosClient from './config'
import { ProductPayload } from './productApi'
import { ApiResponse, SearchPayload } from './termApi'

export interface ArticlePayload {
  [key: string]: unknown
}

const articleApi = {
  create(body: ProductPayload) {
    return axiosClient.post<ApiResponse>('/api/v1/post/create', body)
  },

  searchPage(searchDto: SearchPayload) {
    return axiosClient.get<ApiResponse>('/api/v1/post/page', {
      params: searchDto,
    })
  },

  getTopArticle(searchDto?: any) {
    return axiosClient.get<ApiResponse>('/api/v1/post/top')
  },

  getById(id: number) {
    return axiosClient.get<ApiResponse>(`/api/v1/post/${id}`)
  },

  getByPostName(postName: string) {
    return axiosClient.get<ApiResponse>(`/api/v1/post/post-name/${postName}`)
  },

  deleteIds(ids: (string | number)[]) {
    return axiosClient.delete<any, ApiResponse>('/api/v1/post', {
      params: { ids },
      paramsSerializer: (queryParams) => {
        const searchParams = new URLSearchParams()
        Object.entries(queryParams || {}).forEach(([key, value]) => {
          if (Array.isArray(value)) {
            value.forEach((item) => searchParams.append(key, String(item)))
          } else if (value !== undefined && value !== null) {
            searchParams.append(key, String(value))
          }
        })
        return searchParams.toString()
      },
    })
  },
}

export default articleApi
