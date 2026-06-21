import request from '@/utils/request.js'

/**
 * 请假管理API
 */
export function leaveSubmitAPI(data) {
  return request({
    url: '/leave-requests',
    method: 'post',
    data
  })
}

export function leavePageAPI(params) {
  return request({
    url: '/leave-requests',
    method: 'get',
    params
  })
}

export function leaveGetInfoAPI(id) {
  return request({
    url: `/leave-requests/${id}`,
    method: 'get'
  })
}

export function leaveApproveAPI(data) {
  return request({
    url: '/leave-requests/approve',
    method: 'put',
    data
  })
}

export function leaveGetByStudentAPI(studentId) {
  return request({
    url: `/leave-requests/student/${studentId}`,
    method: 'get'
  })
}

export function leaveGetApprovalsAPI(id) {
  return request({
    url: `/leave-requests/${id}/approvals`,
    method: 'get'
  })
}
