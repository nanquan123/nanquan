<script setup>
import { computed, onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import {
  assignRolePermissionsApi,
  listPermissionsApi,
  listRolePermissionsApi,
  listRolesApi
} from '@/api/rbac'

const roleList = ref([])
const permissionList = ref([])
const selectedRole = ref(null)
const checkedPermissionIds = ref([])
const loading = ref(false)

const roleNameMap = {
  SUPER_ADMIN: '超级管理员',
  HEAD_TEACHER: '班主任',
  TEACHER: '讲师',
  STUDENT_MANAGER: '学工主管',
  TEACHING_MANAGER: '教研主管',
  CONSULTANT: '咨询师'
}

const permissionNameMap = {
  'dept:view': '部门查看',
  'dept:create': '部门新增',
  'dept:update': '部门修改',
  'dept:delete': '部门删除',
  'emp:view': '员工查看',
  'emp:create': '员工新增',
  'emp:update': '员工修改',
  'emp:delete': '员工删除',
  'emp:salary:view': '薪资变更查看',
  'rbac:view': '角色权限查看',
  'rbac:assign_role': '员工分配角色',
  'rbac:assign_permission': '角色分配权限',
  'dict:view': '字典查看',
  'dict:manage': '字典维护',
  'clazz:view': '班级查看',
  'clazz:create': '班级新增',
  'clazz:update': '班级修改',
  'clazz:delete': '班级删除',
  'student:view': '学员查看',
  'student:create': '学员新增',
  'student:update': '学员修改',
  'student:delete': '学员删除',
  'student:violation:view': '学员违纪查看',
  'student:violation:handle': '学员违纪处理',
  'course:view': '课程查看',
  'course:create': '课程新增',
  'course:update': '课程修改',
  'course:delete': '课程删除',
  'attendance:view': '考勤查看',
  'attendance:start': '发起签到',
  'attendance:sign': '手动签到',
  'attendance:end': '结束签到',
  'attendance:batch_sign': '批量签到',
  'leave:view': '请假查看',
  'leave:submit': '提交请假',
  'leave:approve_head': '请假班主任审批',
  'leave:approve_manager': '请假主管审批',
  'task:view': '待办查看',
  'task:handle': '待办处理',
  'log:view': '日志查看',
  'report:emp': '员工统计',
  'report:student': '学员统计',
  'report:attendance': '考勤统计',
  'upload:image': '文件上传'
}

const moduleNameMap = {
  dept: '部门',
  emp: '员工',
  clazz: '班级',
  student: '学员',
  course: '课程',
  attendance: '考勤',
  leave: '请假',
  task: '待办',
  log: '日志',
  report: '报表',
  upload: '上传',
  rbac: '权限',
  dict: '字典'
}

const groupedPermissions = computed(() => {
  const groups = {}
  permissionList.value.forEach((permission) => {
    const module = permission.module || 'other'
    if (!groups[module]) groups[module] = []
    groups[module].push(permission)
  })
  return groups
})

const displayRoleName = (role) => roleNameMap[role.roleCode] || role.roleName
const displayPermissionName = (permission) => permissionNameMap[permission.permissionCode] || permission.permissionName
const displayModuleName = (module) => moduleNameMap[module] || module

const loadBaseData = async () => {
  loading.value = true
  try {
    const [rolesResult, permissionsResult] = await Promise.all([listRolesApi(), listPermissionsApi()])
    if (rolesResult.code) {
      roleList.value = rolesResult.data || []
    }
    if (permissionsResult.code) {
      permissionList.value = permissionsResult.data || []
    }
    if (roleList.value.length) {
      await selectRole(roleList.value[0])
    }
  } finally {
    loading.value = false
  }
}

const selectRole = async (role) => {
  selectedRole.value = role
  const result = await listRolePermissionsApi(role.id)
  if (result.code) {
    checkedPermissionIds.value = (result.data || []).map((permission) => permission.id)
  }
}

const saveRolePermissions = async () => {
  if (!selectedRole.value) return
  const result = await assignRolePermissionsApi(selectedRole.value.id, checkedPermissionIds.value)
  if (result.code) {
    ElMessage.success('角色权限保存成功')
  }
}

onMounted(loadBaseData)
</script>

<template>
  <div class="rbac-page" v-loading="loading">
    <div class="page-header">
      <h1>角色权限管理</h1>
      <p>维护角色与权限的对应关系。保存后，新登录用户会携带最新权限。</p>
    </div>

    <el-row :gutter="16">
      <el-col :span="8">
        <el-card class="panel" shadow="never">
          <template #header>角色列表</template>
          <el-table :data="roleList" highlight-current-row @row-click="selectRole">
            <el-table-column label="角色" min-width="120">
              <template #default="scope">
                <div class="role-name">{{ displayRoleName(scope.row) }}</div>
                <div class="code">{{ scope.row.roleCode }}</div>
              </template>
            </el-table-column>
            <el-table-column label="状态" width="70" align="center">
              <template #default="scope">
                <el-tag v-if="scope.row.status === 1" size="small" type="success">启用</el-tag>
                <el-tag v-else size="small" type="info">停用</el-tag>
              </template>
            </el-table-column>
          </el-table>
        </el-card>
      </el-col>

      <el-col :span="16">
        <el-card class="panel" shadow="never">
          <template #header>
            <div class="card-header">
              <span>
                权限配置
                <template v-if="selectedRole">：{{ displayRoleName(selectedRole) }}</template>
              </span>
              <el-button v-permission="'rbac:assign_permission'" type="primary" @click="saveRolePermissions">保存权限</el-button>
            </div>
          </template>

          <el-checkbox-group v-model="checkedPermissionIds">
            <div v-for="(permissions, module) in groupedPermissions" :key="module" class="permission-group">
              <div class="group-title">{{ displayModuleName(module) }}</div>
              <el-row :gutter="12">
                <el-col v-for="permission in permissions" :key="permission.id" :span="12">
                  <el-checkbox class="permission-item" :label="permission.id">
                    <span class="permission-name">{{ displayPermissionName(permission) }}</span>
                    <span class="code">{{ permission.permissionCode }}</span>
                  </el-checkbox>
                </el-col>
              </el-row>
            </div>
          </el-checkbox-group>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<style scoped>
.rbac-page {
  padding-bottom: 16px;
}

.page-header {
  margin-bottom: 16px;
}

.page-header h1 {
  margin: 0 0 6px;
  font-size: 24px;
}

.page-header p {
  margin: 0;
  color: #606266;
}

.panel {
  border-radius: 6px;
}

.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.role-name,
.permission-name {
  font-weight: 600;
}

.code {
  color: #909399;
  font-size: 12px;
  margin-left: 6px;
}

.permission-group {
  border-bottom: 1px solid #ebeef5;
  padding: 12px 0;
}

.permission-group:last-child {
  border-bottom: 0;
}

.group-title {
  margin-bottom: 8px;
  font-weight: 700;
  color: #303133;
}

.permission-item {
  min-height: 36px;
}
</style>
