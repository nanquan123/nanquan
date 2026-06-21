import request from '@/utils/request'
import requestPublic from '@/utils/request-public'

// 分页查询学员
export const queryPageApi = (name, degree, clazzId, page, pageSize) =>
  request.get(`/students?name=${name}&degree=${degree}&clazzId=${clazzId}&page=${page}&pageSize=${pageSize}`)

// 公开接口：学生端搜索学员（无需登录）
export const publicSearchStudentApi = (name, page, pageSize) =>
  requestPublic.get(`/students/public/search?name=${name || ''}&page=${page || 1}&pageSize=${pageSize || 50}`)

// 新增学员
export const addApi = (student) => request.post('/students', student)

// 根据ID查询学员
export const queryInfoApi = (id) => request.get(`/students/${id}`)

// 修改学员
export const updateApi = (student) => request.put('/students', student)

// 删除学员（支持单个和批量）
export const deleteApi = (ids) => request.delete(`/students/${ids}`)

// 违纪处理
export const violationApi = (id, score, reason, courseId) =>
  request.put(`/students/violation/${id}/${score}`, null, {
    params: { reason, courseId }
  })

// 查询学员违纪历史记录
export const getViolationLogsApi = (id) => request.get(`/students/${id}/violations`)

export const getViolationCoursesApi = (id) => request.get(`/students/${id}/violation-courses`)
