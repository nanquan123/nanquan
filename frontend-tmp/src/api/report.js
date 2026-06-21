import request from '@/utils/request'

// 员工职位统计
export const queryEmpJobDataApi = () => request.get('/report/empJobData')

// 员工性别统计
export const queryEmpGenderDataApi = () => request.get('/report/empGenderData')

// 学员学历统计
export const queryStuDegreeDataApi = () => request.get('/report/studentDegreeData')

// 班级人数统计
export const queryStuCountDataApi = () => request.get('/report/studentCountData')
