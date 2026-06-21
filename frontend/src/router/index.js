import { createRouter, createWebHistory } from 'vue-router'
import { ElMessage } from 'element-plus'
import { getLoginUser, hasAnyPermission } from '@/utils/auth'

import IndexView from '@/views/index/index.vue'
import ClazzView from '@/views/clazz/index.vue'
import DeptView from '@/views/dept/index.vue'
import EmpView from '@/views/emp/index.vue'
import LogView from '@/views/log/index.vue'
import StuView from '@/views/stu/index.vue'
import DictView from '@/views/dict/index.vue'
import EmpReportView from '@/views/report/emp/index.vue'
import StuReportView from '@/views/report/stu/index.vue'
import LayoutView from '@/views/layout/index.vue'
import LoginView from '@/views/login/index.vue'
import CourseView from '@/views/course/index.vue'
import AttendanceView from '@/views/attendance/index.vue'
import LeaveView from '@/views/leave/index.vue'
import StudentSignView from '@/views/attendance/studentSign.vue'
import AttendanceReportView from '@/views/report/attendance/index.vue'
import RbacView from '@/views/rbac/index.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      component: LayoutView,
      redirect: '/index',
      children: [
        { path: 'index', name: 'index', component: IndexView, meta: { title: '首页' } },
        { path: 'clazz', name: 'clazz', component: ClazzView, meta: { title: '班级管理', permissions: ['clazz:view'] } },
        { path: 'stu', name: 'stu', component: StuView, meta: { title: '学员管理', permissions: ['student:view'] } },
        { path: 'dept', name: 'dept', component: DeptView, meta: { title: '部门管理', permissions: ['dept:view'] } },
        { path: 'emp', name: 'emp', component: EmpView, meta: { title: '员工管理', permissions: ['emp:view'] } },
        { path: 'rbac', name: 'rbac', component: RbacView, meta: { title: '角色权限', permissions: ['rbac:view'] } },
        { path: 'log', name: 'log', component: LogView, meta: { title: '操作日志', permissions: ['log:view'] } },
        { path: 'dict', name: 'dict', component: DictView, meta: { title: '字典管理', permissions: ['dict:view'] } },
        { path: 'empReport', name: 'empReport', component: EmpReportView, meta: { title: '员工统计', permissions: ['report:emp'] } },
        { path: 'stuReport', name: 'stuReport', component: StuReportView, meta: { title: '学员统计', permissions: ['report:student'] } },
        { path: 'attendanceReport', name: 'attendanceReport', component: AttendanceReportView, meta: { title: '考勤统计', permissions: ['report:attendance'] } },
        { path: 'course', name: 'course', component: CourseView, meta: { title: '课程管理', permissions: ['course:view'] } },
        { path: 'attendance', name: 'attendance', component: AttendanceView, meta: { title: '考勤管理', permissions: ['attendance:view'] } },
        { path: 'leave', name: 'leave', component: LeaveView, meta: { title: '请假审批', permissions: ['leave:view'] } }
      ]
    },
    { path: '/login', name: 'login', component: LoginView },
    { path: '/student-sign', name: 'studentSign', component: StudentSignView }
  ]
})

router.beforeEach((to) => {
  if (to.path === '/login' || to.path === '/student-sign') return true

  const user = getLoginUser()
  if (!user?.token) {
    return '/login'
  }

  const requiredPermissions = to.meta?.permissions
  if (requiredPermissions && !hasAnyPermission(requiredPermissions)) {
    ElMessage.error('没有权限访问该页面')
    return '/index'
  }

  return true
})

export default router
