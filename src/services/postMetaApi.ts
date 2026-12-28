import axiosClient from './config'

export interface ProductPayload {
  [key: string]: unknown
}

export interface SearchPayload {
  keyword?: string,
  pageIndex?: number,
  pageSize?: number,
  
}

export interface ApiResponse {
  code?: number
  message?: string
  [key: string]: unknown
}


const postMetaApi = {
  create(body: ProductPayload) {
    return axiosClient.post<ApiResponse>('/api/v1/post-meta/create', body)
  },

  searchPage(searchDto: SearchPayload){
    return axiosClient.get<ApiResponse>('/api/v1/post-meta/page', {params: searchDto})
  },

  getById(id:number){
    return axiosClient.get<ApiResponse>(`/api/v1/post-meta/${id}`);
  },

  getAllByPostId(postId:number){
    return axiosClient.get<ApiResponse>(`/api/v1/post-meta/post/${postId}`);
  },

  deleteIds(id: (string | number)[]) {
    return axiosClient.delete<any, ApiResponse>('/api/v1/post-meta/ids', {
      params: { id },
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

export default postMetaApi
