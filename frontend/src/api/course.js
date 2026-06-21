import request from '@/utils/request.js'

/**
 * 课程管理API
 */
export function coursePageAPI(params) {
  return request({
    url: '/courses',
    method: 'get',
    params
  })
}

export function courseSaveAPI(data) {
  return request({
    url: '/courses',
    method: 'post',
    data
  })
}

export function courseGetInfoAPI(id) {
  return request({
    url: `/courses/${id}`,
    method: 'get'
  })
}

export function courseUpdateAPI(data) {
  return request({
    url: '/courses',
    method: 'put',
    data
  })
}

export function courseDeleteAPI(id) {
  return request({
    url: `/courses/${id}`,
    method: 'delete'
  })
}

/**
 * 获取所有课程名称列表（去重，供下拉框使用）
 */
export function getAllCourseNamesAPI() {
  return request({
    url: '/courses/names',
    method: 'get'
  })
}

export function courseStudentsAPI(id) {
  return request({
    url: `/courses/${id}/students`,
    method: 'get'
  })
}

export function courseLogsAPI(id) {
  return request({
    url: `/courses/${id}/logs`,
    method: 'get'
  })
}
