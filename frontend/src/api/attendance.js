import request from '@/utils/request.js'
import requestPublic from '@/utils/request-public.js'

/**
 * 考勤管理API
 */
export function startSignAPI(courseId, signType) {
  return request({
    url: `/attendance/start/${courseId}`,
    method: 'post',
    params: { signType }
  })
}

export function signAPI(data) {
  return request({
    url: '/attendance/sign',
    method: 'put',
    data
  })
}

export function batchSignAPI(data) {
  return request({
    url: '/attendance/batch-sign',
    method: 'put',
    data
  })
}

export function endSignAPI(courseId) {
  return request({
    url: `/attendance/end/${courseId}`,
    method: 'put'
  })
}

export function getAttendanceByCourseAPI(courseId) {
  return request({
    url: `/attendance/course/${courseId}`,
    method: 'get'
  })
}

export function getAttendanceByStudentAPI(studentId) {
  return request({
    url: `/attendance/student/${studentId}`,
    method: 'get'
  })
}

export function scanSignAPI(courseId, studentId) {
  return requestPublic({
    url: `/attendance/scan-sign/${courseId}`,
    method: 'post',
    params: { studentId }
  })
}

export function codeSignAPI(data) {
  return requestPublic({
    url: '/attendance/code-sign',
    method: 'post',
    data
  })
}

/**
 * 查询所有课程的考勤率统计（用于考勤信息统计图表）
 */
export function getAttendanceRateStatsAPI() {
  return request({
    url: '/attendance/stats/rate',
    method: 'get'
  })
}
