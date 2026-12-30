import axiosClient from './config'

export interface ProductPayload {
  [key: string]: unknown
}

export interface SearchPayload {
  keyword?: string,
  pageIndex?: number,
  pageSize?: number,
  taxonomy?: string,
}

export interface ApiResponse {
  code?: number
  message?: string
  [key: string]: unknown
}


const productApi = {
  create(body: ProductPayload) {
    return axiosClient.post<ApiResponse>('/api/v1/post/create', body)
  },

  searchPage(searchDto: SearchPayload){
    return axiosClient.get<ApiResponse>('/api/v1/post/page', {params: searchDto})
  },

  getById(id:number){
    return axiosClient.get<ApiResponse>(`/api/v1/post/${id}`);
  },

    getTopRefProduct(searchDto?: any) {
    return axiosClient.get<ApiResponse>('/api/v1/post/top')
  },

    getByProductName(productName: string) {
    return axiosClient.get<ApiResponse>(`/api/v1/post/product-name/${productName}`)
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

export default productApi
