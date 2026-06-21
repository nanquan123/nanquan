import request from '@/utils/request'

export const queryPageApi = (params) => request.get('/emps', { params })

export const addApi = (emp) => request.post('/emps', emp)

export const queryInfoApi = (id) => request.get(`/emps/${id}`)

export const updateApi = (emp) => request.put('/emps', emp)

export const deleteApi = (ids) => request.delete(`/emps?ids=${ids}`)

export const querySalaryLogApi = (empId) => request.get(`/salary-log/${empId}`)

export const queryTeachersApi = () => request.get('/emps/teachers')

export const queryCourseTeachersApi = () => request.get('/emps/course-teachers')
