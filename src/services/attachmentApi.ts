import axios from 'axios'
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
  
}

export interface ApiResponse {
  code?: number
  message?: string
  [key: string]: unknown
}

export interface AttachmentProps {
  filename: string;
  size: number;
}

export interface AttachmentResponse {
  id?: number
  name?: string
  url?: string
  userId?: number
  peopleId?: number
  fileType?: string
  objectKey?: string
  type: number
  size: number
}

export interface AttachmentMinIoRequest {
  url?: string
  file?: File
}

export interface FileUploadResponse {
  id?: string | number
  fileName: string
  fileUrl: string
  fileType?: string
  size?: number
}

const attachmentApi = {


uploadFiles(formData: FormData): Promise<AttachmentResponse> {
  return axiosClient.post('/common-service/api/v1/attachment/upload/files', formData, 
    {
      headers: {
        'Content-Type' : 'multipart/form-data'
      }
    }
  )
},


uploadListFile(files: File[]): Promise<FileUploadResponse[]> {
    const formData = new FormData()

    files.forEach((file) => {
      const uploadFilename =
        file.type === 'image/webp'
          ? file.name.replace(/\.[^/.]+$/, '.webp')
          : file.name

      formData.append('files', file, uploadFilename)
    })

    return axiosClient.post('/common-service/api/v1/attachment/upload', formData)
  },



  async upLoadProgressFile(
    fileProps: AttachmentMinIoRequest,
    onProgress?: (percent: number) => void
  ): Promise<any> {
    try {
      const response = await axios.put(
        fileProps.url,
        fileProps.file,
        {
          headers: {
            'Content-Type': fileProps.file.type || 'application/zip',
          },
          onUploadProgress: (progressEvent) => {
            if (progressEvent.total) {
              const percentCompleted = Math.round((progressEvent.loaded * 100) / progressEvent.total);
              if (onProgress) {
                onProgress(percentCompleted >= 100 ? 99 : percentCompleted);
              }
            }
          }
        }
      );

      if (onProgress) {
        onProgress(100);
      }

      return response.data || { success: true };

    } catch (error: any) {
      return {
        error: true,
        failed: true,
        message: error.response?.data?.message || error.message || 'Lỗi kết nối đến Storage'
      };
    }
  },

  create(body: TermPayload) {
    return axiosClient.post<ApiResponse>('/api/v1/attachment/create', body)
  },

  searchPage(searchDto: SearchPayload){
    return axiosClient.get<ApiResponse>('/api/v1/attachment/page', {params: searchDto})
  },

  getById(id:number){
    return axiosClient.get<ApiResponse>(`/api/v1/attachment/${id}`);
  },

  deleteIds(ids: (string | number)[]) {
    return axiosClient.delete<any, ApiResponse>('/api/v1/attachment', {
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

export default attachmentApi
