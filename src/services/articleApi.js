import axiosClient from "./config"

const articleApi = {
  // Lấy thông tin cá nhân (tự động có Bearer Token)
  getArticle() {
    return axiosClient.get('/users/profile')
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

export default articleApi
