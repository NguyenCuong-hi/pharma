import axiosClient from "./config"

const termApi = {
  // Lấy thông tin cá nhân (tự động có Bearer Token)
  getProduct() {
    return axiosClient.get('/users/profile')
  },

  createTerm(body){
    return axiosClient.post('/api/v1/term/create', body)
  },

  // Cập nhật thông tin
  updateProfile(data) {
    return axiosClient.put('/users/profile', data)
  },

  // Lấy danh sách có truyền params (?page=1&limit=10)
  getAllUsers(params) {
    return axiosClient.get('/users', { params })
  }
}

export default termApi
