import axiosClient from './config'

export interface TermPayload {
  termId?: string
  name: string
  slug: string
  termGroup: string
  taxonomy: string[]
  description: string
  parent: string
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

const termApi = {

  create(body: TermPayload []) {
    return axiosClient.post<ApiResponse>('/api/v1/term/create', body)
  },

  searchPage(searchDto: SearchPayload){
    return axiosClient.get<ApiResponse>('/api/v1/term/page', {params: searchDto})
  },

  getById(id:number){
    return axiosClient.get<ApiResponse>(`/api/v1/term/${id}`);
  },

  deleteIds(id: (string | number)[]) {
    return axiosClient.delete<any, ApiResponse>('/api/v1/term/ids', {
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

export default termApi
