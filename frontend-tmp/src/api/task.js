import request from '@/utils/request.js'

/**
 * 待办任务API
 */
export function getPendingTasksAPI(assigneeId) {
  return request({
    url: `/tasks/pending/${assigneeId}`,
    method: 'get'
  })
}

export function countPendingTasksAPI(assigneeId) {
  return request({
    url: `/tasks/count/${assigneeId}`,
    method: 'get'
  })
}
