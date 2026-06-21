<script setup>
import { onMounted, ref, watch } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { queryPageApi, addApi, queryInfoApi, updateApi, deleteApi, querySalaryLogApi } from '@/api/emp'
import { queryAllApi as queryAllDeptApi } from '@/api/dept'
import { assignEmpRolesApi, listEmpRolesApi, listRolesApi } from '@/api/rbac'
import { hasAnyPermission } from '@/utils/auth'

const token = ref('')
const depts = ref([])
const empList = ref([])
const roleOptions = ref([])
const salaryLogList = ref([])
const selectedIds = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const background = ref(true)

const searchEmp = ref({ name: '', gender: '', deptId: '', roleId: '', date: [], begin: '', end: '' })
const employee = ref(defaultEmployee())
const dialogVisible = ref(false)
const dialogTitle = ref('新增员工')
const empFormRef = ref()

const roleDialogVisible = ref(false)
const roleDialogTitle = ref('分配角色')
const roleTargetEmpId = ref(null)
const checkedRoleIds = ref([])

const genders = [
  { name: '男', value: 1 },
  { name: '女', value: 2 }
]

const roleNameMap = {
  SUPER_ADMIN: '超级管理员',
  HEAD_TEACHER: '班主任',
  TEACHER: '讲师',
  STUDENT_MANAGER: '学工主管',
  TEACHING_MANAGER: '教研主管',
  CONSULTANT: '咨询师'
}

const rules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 2, max: 20, message: '用户名长度应在 2 到 20 个字符之间', trigger: 'blur' }
  ],
  name: [
    { required: true, message: '请输入姓名', trigger: 'blur' },
    { min: 2, max: 10, message: '姓名长度应在 2 到 10 个字符之间', trigger: 'blur' }
  ],
  gender: [{ required: true, message: '请选择性别', trigger: 'change' }],
  phone: [
    { required: true, message: '请输入手机号', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '请输入有效的手机号', trigger: 'blur' }
  ],
  roleIds: [{ required: true, message: '请选择至少一个角色/职位', trigger: 'change' }]
}

function defaultEmployee() {
  return {
    username: '',
    name: '',
    gender: '',
    phone: '',
    job: '',
    salary: '',
    deptId: '',
    entryDate: '',
    image: '',
    roleIds: [],
    exprList: []
  }
}

const displayRoleName = (role) => roleNameMap[role.roleCode] || role.roleName

const formatRoleNames = (row) => {
  if (row.roleNames) {
    return row.roleNames
      .split(',')
      .map((name, index) => {
        const code = row.roleCodes?.split(',')[index]
        return roleNameMap[code] || name
      })
      .join('、')
  }
  return '-'
}

watch(
  () => searchEmp.value.date,
  (value) => {
    if (value && value.length === 2) {
      searchEmp.value.begin = value[0]
      searchEmp.value.end = value[1]
      return
    }
    searchEmp.value.begin = ''
    searchEmp.value.end = ''
  }
)

watch(
  () => employee.value.exprList,
  () => {
    employee.value.exprList?.forEach((expr) => {
      if (expr.exprDate && expr.exprDate.length === 2) {
        expr.begin = expr.exprDate[0]
        expr.end = expr.exprDate[1]
      }
    })
  },
  { deep: true }
)

onMounted(() => {
  const loginUser = JSON.parse(localStorage.getItem('loginUser'))
  token.value = loginUser?.token || ''
  search()
  queryAllDepts()
  queryRoles()
})

const queryRoles = async () => {
  if (!hasAnyPermission(['rbac:view', 'rbac:assign_role'])) return
  const result = await listRolesApi()
  if (result.code) {
    roleOptions.value = result.data || []
  }
}

const queryAllDepts = async () => {
  const result = await queryAllDeptApi()
  if (result.code) {
    depts.value = result.data
  }
}

const search = async () => {
  const result = await queryPageApi({
    name: searchEmp.value.name,
    gender: searchEmp.value.gender,
    deptId: searchEmp.value.deptId,
    roleId: searchEmp.value.roleId,
    begin: searchEmp.value.begin,
    end: searchEmp.value.end,
    page: currentPage.value,
    pageSize: pageSize.value
  })
  if (result.code) {
    empList.value = result.data.rows
    total.value = result.data.total
  }
}

const clear = () => {
  searchEmp.value = { name: '', gender: '', deptId: '', roleId: '', date: [], begin: '', end: '' }
  currentPage.value = 1
  search()
}

const addEmp = () => {
  employee.value = defaultEmployee()
  salaryLogList.value = []
  dialogTitle.value = '新增员工'
  dialogVisible.value = true
  if (empFormRef.value) empFormRef.value.resetFields()
}

const edit = async (id) => {
  const result = await queryInfoApi(id)
  if (!result.code) return
  dialogTitle.value = '修改员工'
  employee.value = {
    ...defaultEmployee(),
    ...result.data,
    roleIds: result.data.roleIds || []
  }
  employee.value.exprList?.forEach((expr) => {
    expr.exprDate = [expr.begin, expr.end]
  })
  const salaryResult = await querySalaryLogApi(id)
  salaryLogList.value = salaryResult.code ? salaryResult.data || [] : []
  dialogVisible.value = true
}

const save = async () => {
  if (!empFormRef.value) return
  await empFormRef.value.validate(async (valid) => {
    if (!valid) {
      ElMessage.error('表单校验不通过')
      return
    }
    const result = employee.value.id ? await updateApi(employee.value) : await addApi(employee.value)
    if (result.code) {
      ElMessage.success('保存成功')
      dialogVisible.value = false
      search()
    }
  })
}

const deleteById = (id) => {
  ElMessageBox.confirm('确认删除该员工吗？', '提示', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    type: 'warning'
  })
    .then(async () => {
      const result = await deleteApi(id)
      if (result.code) {
        ElMessage.success('删除成功')
        search()
      }
    })
    .catch(() => ElMessage.info('已取消删除'))
}

const deleteByIds = () => {
  if (!selectedIds.value.length) {
    ElMessage.info('请先选择要删除的员工')
    return
  }
  ElMessageBox.confirm('确认删除选中的员工吗？', '提示', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    type: 'warning'
  })
    .then(async () => {
      const result = await deleteApi(selectedIds.value)
      if (result.code) {
        ElMessage.success('删除成功')
        search()
      }
    })
    .catch(() => ElMessage.info('已取消删除'))
}

const handleSelectionChange = (selection) => {
  selectedIds.value = selection.map((item) => item.id)
}

const handleSizeChange = () => search()
const handleCurrentChange = () => search()

const addExprItem = () => {
  employee.value.exprList.push({ company: '', job: '', begin: '', end: '', exprDate: [] })
}

const delExprItem = (index) => {
  employee.value.exprList.splice(index, 1)
}

const handleAvatarSuccess = (response) => {
  employee.value.image = response.data
}

const beforeAvatarUpload = (rawFile) => {
  if (rawFile.type !== 'image/jpeg' && rawFile.type !== 'image/png') {
    ElMessage.error('只支持上传图片')
    return false
  }
  if (rawFile.size / 1024 / 1024 > 10) {
    ElMessage.error('只能上传 10M 以内图片')
    return false
  }
  return true
}

const openAssignRoles = async (row) => {
  roleTargetEmpId.value = row.id
  roleDialogTitle.value = `分配角色 - ${row.name}`
  const [rolesResult, empRolesResult] = await Promise.all([listRolesApi(), listEmpRolesApi(row.id)])
  if (rolesResult.code) roleOptions.value = rolesResult.data || []
  if (empRolesResult.code) checkedRoleIds.value = (empRolesResult.data || []).map((role) => role.id)
  roleDialogVisible.value = true
}

const saveEmpRoles = async () => {
  const result = await assignEmpRolesApi(roleTargetEmpId.value, checkedRoleIds.value)
  if (result.code) {
    ElMessage.success('角色分配成功')
    roleDialogVisible.value = false
    search()
  }
}
</script>

<template>
  <h1>员工管理</h1>

  <div class="container">
    <el-form class="emp-search-form" :model="searchEmp">
      <el-form-item label="姓名">
        <el-input v-model="searchEmp.name" placeholder="请输入员工姓名" clearable />
      </el-form-item>
      <el-form-item label="性别">
        <el-select v-model="searchEmp.gender" placeholder="请选择性别" clearable>
          <el-option label="男" value="1" />
          <el-option label="女" value="2" />
        </el-select>
      </el-form-item>
      <el-form-item label="部门">
        <el-select v-model="searchEmp.deptId" placeholder="请选择部门" clearable>
          <el-option v-for="d in depts" :key="d.id" :label="d.name" :value="d.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="角色/职位">
        <el-select v-model="searchEmp.roleId" placeholder="请选择角色/职位" clearable>
          <el-option v-for="role in roleOptions" :key="role.id" :label="displayRoleName(role)" :value="role.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="入职时间" class="date-item">
        <el-date-picker
          v-model="searchEmp.date"
          type="daterange"
          range-separator="至"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          value-format="YYYY-MM-DD"
        />
      </el-form-item>
      <el-form-item class="action-item">
        <el-button type="primary" @click="search">查询</el-button>
        <el-button @click="clear">清空</el-button>
      </el-form-item>
    </el-form>
  </div>

  <div class="container">
    <el-button v-permission="'emp:create'" type="primary" @click="addEmp">+ 新增员工</el-button>
    <el-button v-permission="'emp:delete'" type="danger" @click="deleteByIds">- 批量删除</el-button>
  </div>

  <div class="container">
    <el-table :data="empList" border @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column prop="name" label="姓名" width="110" align="center" />
      <el-table-column label="性别" width="80" align="center">
        <template #default="scope">{{ scope.row.gender == 1 ? '男' : '女' }}</template>
      </el-table-column>
      <el-table-column label="头像" width="90" align="center">
        <template #default="scope"><img :src="scope.row.image" height="30" /></template>
      </el-table-column>
      <el-table-column prop="deptName" label="所属部门" width="120" align="center" />
      <el-table-column label="角色/职位" min-width="180" align="center">
        <template #default="scope">{{ formatRoleNames(scope.row) }}</template>
      </el-table-column>
      <el-table-column prop="entryDate" label="入职日期" width="120" align="center" />
      <el-table-column prop="updateTime" label="最后操作时间" width="180" align="center" />
      <el-table-column label="操作" width="300" align="center">
        <template #default="scope">
          <el-button v-permission="'emp:update'" type="primary" size="small" @click="edit(scope.row.id)">
            <el-icon><EditPen /></el-icon> 编辑
          </el-button>
          <el-button v-if="false" v-permission="'rbac:assign_role'" type="success" size="small" @click="openAssignRoles(scope.row)">
            <el-icon><Lock /></el-icon> 分配角色
          </el-button>
          <el-button v-permission="'emp:delete'" type="danger" size="small" @click="deleteById(scope.row.id)">
            <el-icon><Delete /></el-icon> 删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>

  <div class="container">
    <el-pagination
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :page-sizes="[5, 10, 20, 30, 50]"
      :background="background"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
    />
  </div>

  <el-dialog v-model="dialogVisible" :title="dialogTitle" width="760">
    <el-form ref="empFormRef" :model="employee" :rules="rules" label-width="90px">
      <el-row :gutter="20">
        <el-col :span="12"><el-form-item label="用户名" prop="username"><el-input v-model="employee.username" /></el-form-item></el-col>
        <el-col :span="12"><el-form-item label="姓名" prop="name"><el-input v-model="employee.name" /></el-form-item></el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="性别" prop="gender">
            <el-select v-model="employee.gender" style="width: 100%">
              <el-option v-for="g in genders" :key="g.value" :label="g.name" :value="g.value" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12"><el-form-item label="手机号" prop="phone"><el-input v-model="employee.phone" /></el-form-item></el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="角色/职位" prop="roleIds">
            <el-select v-model="employee.roleIds" multiple collapse-tags style="width: 100%" placeholder="可选择多个角色">
              <el-option v-for="role in roleOptions" :key="role.id" :label="displayRoleName(role)" :value="role.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12"><el-form-item label="薪资"><el-input v-model="employee.salary" /></el-form-item></el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="所属部门">
            <el-select v-model="employee.deptId" style="width: 100%">
              <el-option v-for="d in depts" :key="d.id" :label="d.name" :value="d.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="入职日期">
            <el-date-picker v-model="employee.entryDate" type="date" style="width: 100%" value-format="YYYY-MM-DD" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-form-item label="头像">
        <el-upload
          class="avatar-uploader"
          action="/api/upload"
          :headers="{ token }"
          :show-file-list="false"
          :on-success="handleAvatarSuccess"
          :before-upload="beforeAvatarUpload"
        >
          <img v-if="employee.image" :src="employee.image" class="avatar" />
          <el-icon v-else class="avatar-uploader-icon"><Plus /></el-icon>
        </el-upload>
      </el-form-item>

      <el-form-item label="工作经历">
        <el-button type="success" size="small" @click="addExprItem">+ 添加工作经历</el-button>
      </el-form-item>
      <el-row v-for="(expr, index) in employee.exprList" :key="index" :gutter="8">
        <el-col :span="10">
          <el-form-item label="时间" label-width="60px">
            <el-date-picker v-model="expr.exprDate" type="daterange" range-separator="至" value-format="YYYY-MM-DD" />
          </el-form-item>
        </el-col>
        <el-col :span="5"><el-form-item label="公司" label-width="60px"><el-input v-model="expr.company" /></el-form-item></el-col>
        <el-col :span="5"><el-form-item label="职位" label-width="60px"><el-input v-model="expr.job" /></el-form-item></el-col>
        <el-col :span="4"><el-button type="danger" @click="delExprItem(index)">删除</el-button></el-col>
      </el-row>

      <el-divider v-if="employee.id" content-position="left">薪资变更历史</el-divider>
      <el-table v-if="employee.id" :data="salaryLogList" border size="small" max-height="200">
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="oldSalary" label="变更前薪资" />
        <el-table-column prop="newSalary" label="变更后薪资" />
        <el-table-column prop="changeTime" label="变更时间" />
        <el-table-column prop="operatorName" label="操作人" />
      </el-table>
    </el-form>
    <template #footer>
      <el-button @click="dialogVisible = false">取消</el-button>
      <el-button type="primary" @click="save">保存</el-button>
    </template>
  </el-dialog>

  <el-dialog v-model="roleDialogVisible" :title="roleDialogTitle" width="520">
    <el-checkbox-group v-model="checkedRoleIds">
      <el-space direction="vertical" alignment="flex-start">
        <el-checkbox v-for="role in roleOptions" :key="role.id" :label="role.id">
          {{ displayRoleName(role) }}（{{ role.roleCode }}）
        </el-checkbox>
      </el-space>
    </el-checkbox-group>
    <template #footer>
      <el-button @click="roleDialogVisible = false">取消</el-button>
      <el-button type="primary" @click="saveEmpRoles">保存</el-button>
    </template>
  </el-dialog>
</template>

<style scoped>
.container {
  margin: 12px 0;
}

.emp-search-form {
  display: grid;
  grid-template-columns: 180px 180px 180px 220px minmax(300px, 1fr) 150px;
  gap: 12px 16px;
  align-items: center;
}

.emp-search-form :deep(.el-form-item) {
  margin: 0;
}

.emp-search-form :deep(.el-select),
.emp-search-form :deep(.el-input),
.emp-search-form :deep(.el-date-editor) {
  width: 100%;
}

.action-item :deep(.el-form-item__content) {
  display: flex;
  flex-wrap: nowrap;
  gap: 8px;
}

@media (max-width: 1400px) {
  .emp-search-form {
    grid-template-columns: repeat(3, minmax(180px, 1fr));
  }
}

.avatar {
  width: 78px;
  height: 78px;
  display: block;
}

.avatar-uploader .el-upload {
  border: 1px dashed var(--el-border-color);
  border-radius: 6px;
  cursor: pointer;
  overflow: hidden;
}

.el-icon.avatar-uploader-icon {
  font-size: 28px;
  color: #8c939d;
  width: 78px;
  height: 78px;
  text-align: center;
  border: 1px dashed var(--el-border-color);
}
</style>
