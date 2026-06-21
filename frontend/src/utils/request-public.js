import axios from 'axios'
import { ElMessage } from 'element-plus'

const requestPublic = axios.create({
  baseURL: '/api',
  timeout: 600000
})

const messageMap = {
  'Bad request': '请求参数错误，请检查后重试',
  Unauthorized: '请先登录',
  Forbidden: '没有权限执行该操作',
  'Resource not found': '资源不存在',
  'Business conflict': '当前业务状态不允许该操作',
  'Internal server error': '服务器内部错误，请联系管理员',
  'Data already exists': '数据已存在，请检查唯一字段',
  'No permission': '没有权限执行该操作',
  'Please login first': '请先登录',
  'Upload file is required': '请选择要上传的文件',
  'Upload file is too large': '上传文件过大，请压缩后重试',
  'Upload file extension is required': '上传文件必须包含文件后缀',
  'Unsupported upload file type': '不支持的文件类型，仅支持图片或 PDF'
}

const normalizeMessage = (message) => {
  if (!message) return message
  return messageMap[message] || message
}

const getBusinessMessage = (data, fallback = '请求异常，请稍后重试') => {
  if (!data) return fallback
  if (typeof data === 'string') return normalizeMessage(data)
  return normalizeMessage(data.msg || data.message || fallback)
}

const rejectWithMessage = (message, data) => {
  const error = new Error(message)
  error.responseData = data
  error.messageShown = true
  return Promise.reject(error)
}

requestPublic.interceptors.response.use(
  (response) => {
    const data = response.data
    if (data && Object.prototype.hasOwnProperty.call(data, 'code') && data.code !== 1) {
      const message = getBusinessMessage(data)
      ElMessage.error(message)
      return rejectWithMessage(message, data)
    }
    return data
  },
  (error) => {
    const status = error.response?.status
    const data = error.response?.data
    const fallbackMap = {
      400: '请求参数错误，请检查后重试',
      401: '请先登录',
      403: '没有权限执行该操作',
      404: '请求的资源不存在',
      409: '当前业务状态不允许该操作',
      500: '服务器内部错误，请联系管理员'
    }
    const message = getBusinessMessage(data, fallbackMap[status] || '请求异常，请稍后重试')
    ElMessage.error(message)
    return rejectWithMessage(message, data)
  }
)

export default requestPublic
