<script setup>
import { onMounted, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { queryAllApi as queryAllClazzApi } from '@/api/clazz'
import { queryPageApi, addApi, queryInfoApi, updateApi, deleteApi, violationApi, getViolationLogsApi, getViolationCoursesApi } from '@/api/stu'
import { getDictListApi } from '@/api/dict'


const degrees = ref([
  { name: '初中', value: 1 },
  { name: '高中', value: 2 },
  { name: '大专', value: 3 },
  { name: '本科', value: 4 },
  { name: '硕士', value: 5 },
  { name: '博士', value: 6 }
])
const genders = ref([
  { name: '男', value: 1 },
  { name: '女', value: 2 }
])

const clazzList = ref([])
const queryAllClazz = async () => {
  const result = await queryAllClazzApi()
  if (result.code) clazzList.value = result.data
}

const searchStu = ref({ name: '', degree: '', clazzId: '' })
const stuList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const background = ref(true)

const search = async () => {
  const result = await queryPageApi(
    searchStu.value.name,
    searchStu.value.degree,
    searchStu.value.clazzId,
    currentPage.value,
    pageSize.value
  )
  if (result.code) {
    stuList.value = result.data.rows
    total.value = result.data.total
  }
}

const clear = () => {
  searchStu.value = { name: '', degree: '', clazzId: '' }
  currentPage.value = 1
  search()
}

const handleSizeChange = () => search()
const handleCurrentChange = () => search()

const dialogVisible = ref(false)
const dialogTitle = ref('新增学员')
const stuFormRef = ref()
const student = ref({
  name: '',
  no: '',
  gender: '',
  phone: '',
  idCard: '',
  isCollege: 0,
  address: '',
  degree: '',
  graduationDate: '',
  clazzId: ''
})
const rules = ref({
  name: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
  no: [{ required: true, message: '请输入学号', trigger: 'blur' }],
  gender: [{ required: true, message: '请选择性别', trigger: 'change' }],
  phone: [
    { required: true, message: '请输入手机号', trigger: 'blur' },
    { pattern: /^1[3-9]\d{9}$/, message: '请输入有效手机号', trigger: 'blur' }
  ],
  degree: [{ required: true, message: '请选择学历', trigger: 'change' }],
  graduationDate: [{ required: true, message: '请选择毕业时间', trigger: 'change' }],
  clazzId: [{ required: true, message: '请选择班级', trigger: 'change' }]
})

const addStu = () => {
  dialogVisible.value = true
  dialogTitle.value = '新增学员'
  student.value = {
    name: '',
    no: '',
    gender: '',
    phone: '',
    idCard: '',
    isCollege: 0,
    address: '',
    degree: '',
    graduationDate: '',
    clazzId: ''
  }
  if (stuFormRef.value) stuFormRef.value.resetFields()
}

const edit = async (id) => {
  const result = await queryInfoApi(id)
  if (result.code) {
    dialogVisible.value = true
    dialogTitle.value = '修改学员'
    student.value = result.data
  }
}

const save = async () => {
  if (!stuFormRef.value) return
  stuFormRef.value.validate(async (valid) => {
    if (!valid) {
      ElMessage.error('表单校验不通过')
      return
    }
    let result
    if (student.value.id) {
      result = await updateApi(student.value)
    } else {
      result = await addApi(student.value)
    }
    if (result.code) {
      ElMessage.success('保存成功')
      dialogVisible.value = false
      search()
      return
    }
    ElMessage.error(result.msg)
  })
}

const deleteById = (id) => {
  ElMessageBox.confirm('您确认删除该学员吗?', '提示', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    type: 'warning'
  })
    .then(async () => {
      const result = await deleteApi(id)
      if (result.code) {
        ElMessage.success('删除成功')
        search()
        return
      }
      ElMessage.error(result.msg)
    })
    .catch(() => ElMessage.info('您已取消删除'))
}

const selectedIds = ref([])
const handleSelectionChange = (selection) => {
  selectedIds.value = selection.map((item) => item.id)
}

const deleteByIds = () => {
  ElMessageBox.confirm('您确认删除选中学员吗?', '提示', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    type: 'warning'
  })
    .then(async () => {
      if (!selectedIds.value.length) {
        ElMessage.info('请先选择数据')
        return
      }
      const result = await deleteApi(selectedIds.value.join(','))
      if (result.code) {
        ElMessage.success('删除成功')
        search()
        return
      }
      ElMessage.error(result.msg)
    })
    .catch(() => ElMessage.info('您已取消删除'))
}

// 违纪处理相关
const violationDialogVisible = ref(false)
const violationStudentId = ref(null)
const violationReasons = ref([])
const violationForm = ref({
  reason: '',
  score: 0,
  courseId: ''
})
const violationLogs = ref([])
const violationCourses = ref([])


// 加载预设违纪原因
const loadViolationReasons = async () => {
  const result = await getDictListApi('violation_reason')
  if (result.code) {
    violationReasons.value = result.data
  }
}

// 选择预设原因时自动填入分值
const onViolationReasonChange = (label) => {
  const selected = violationReasons.value.find(r => r.label === label)
  if (selected) {
    violationForm.value.score = selected.score
  }
}

// 打开违纪对话框
const handleViolation = async (id) => {
  violationStudentId.value = id
  violationForm.value = { reason: '', score: 0, courseId: '' }
  // 加载违纪历史记录
  const result = await getViolationLogsApi(id)
  if (result.code) {
    violationLogs.value = result.data
  } else {
    violationLogs.value = []
  }
  const courseResult = await getViolationCoursesApi(id)
  violationCourses.value = courseResult.code ? courseResult.data || [] : []
  violationDialogVisible.value = true
}


// 提交违纪处理
const submitViolation = async () => {
  if (!violationForm.value.reason) {
    ElMessage.warning('请输入或选择违纪原因')
    return
  }
  if (violationForm.value.score <= 0) {
    ElMessage.warning('请输入有效的扣分值')
    return
  }
  const result = await violationApi(violationStudentId.value, violationForm.value.score, violationForm.value.reason, violationForm.value.courseId)
  if (result.code) {
    ElMessage.success('违纪处理成功')
    violationDialogVisible.value = false
    search()
    return
  }
  ElMessage.error(result.msg)
}

onMounted(() => {
  search()
  queryAllClazz()
  loadViolationReasons()
})
</script>

<template>
  <h1>学员管理</h1>

  <div class="container">
    <el-form :inline="true" :model="searchStu">
      <el-form-item label="姓名">
        <el-input v-model="searchStu.name" placeholder="请输入学员姓名" />
      </el-form-item>
      <el-form-item label="学历">
        <el-select v-model="searchStu.degree" placeholder="请选择学历" clearable>
          <el-option v-for="d in degrees" :key="d.value" :label="d.name" :value="d.value" />
        </el-select>
      </el-form-item>
      <el-form-item label="班级">
        <el-select v-model="searchStu.clazzId" placeholder="请选择班级" clearable>
          <el-option v-for="c in clazzList" :key="c.id" :label="c.name" :value="c.id" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button @click="clear">清空</el-button>
      </el-form-item>
    </el-form>
  </div>

  <div class="container">
    <el-button v-permission="'student:create'" type="primary" @click="addStu">+ 新增学员</el-button>
    <el-button v-permission="'student:delete'" type="danger" @click="deleteByIds">- 批量删除</el-button>
  </div>

  <div class="container">
    <el-table :data="stuList" border style="width: 100%" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column prop="name" label="姓名" width="120" align="center" />
      <el-table-column prop="no" label="学号" width="120" align="center" />
      <el-table-column label="性别" width="80" align="center">
        <template #default="scope">{{ scope.row.gender === 1 ? '男' : '女' }}</template>
      </el-table-column>
      <el-table-column prop="phone" label="手机号" min-width="120" align="center" />
      <el-table-column prop="clazzName" label="班级" min-width="140" align="center" />
      <el-table-column label="学历" width="90" align="center">
        <template #default="scope">{{ degrees.find((d) => d.value === scope.row.degree)?.name || '-' }}</template>
      </el-table-column>
      <el-table-column prop="violationCount" label="违纪次数" width="100" align="center" />
      <el-table-column prop="violationScore" label="违纪扣分" width="100" align="center" />
      <el-table-column prop="updateTime" label="最后操作时间" min-width="180" align="center" />
      <el-table-column label="操作" width="280" align="center">
        <template #default="scope">
          <el-button v-permission="'student:update'" type="primary" size="small" @click="edit(scope.row.id)">
            <el-icon><EditPen /></el-icon>
            编辑
          </el-button>
          <el-button v-permission="'student:violation:handle'" type="warning" size="small" @click="handleViolation(scope.row.id)">违纪</el-button>
          <el-button v-permission="'student:delete'" type="danger" size="small" @click="deleteById(scope.row.id)">
            <el-icon><Delete /></el-icon>
            删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>

  <div class="container">
    <el-pagination
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :page-sizes="[5, 10, 20, 30]"
      :background="background"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
    />
  </div>

  <el-dialog v-model="dialogVisible" :title="dialogTitle" width="700">
    <el-form ref="stuFormRef" :model="student" :rules="rules" label-width="90px">
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="姓名" prop="name"><el-input v-model="student.name" /></el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="学号" prop="no"><el-input v-model="student.no" /></el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="性别" prop="gender">
            <el-select v-model="student.gender" style="width: 100%">
              <el-option v-for="g in genders" :key="g.value" :label="g.name" :value="g.value" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="手机号" prop="phone"><el-input v-model="student.phone" /></el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="身份证号"><el-input v-model="student.idCard" /></el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="联系地址"><el-input v-model="student.address" /></el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="学历" prop="degree">
            <el-select v-model="student.degree" style="width: 100%">
              <el-option v-for="d in degrees" :key="d.value" :label="d.name" :value="d.value" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="毕业时间" prop="graduationDate">
            <el-date-picker v-model="student.graduationDate" type="date" style="width: 100%" value-format="YYYY-MM-DD" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="班级" prop="clazzId">
            <el-select v-model="student.clazzId" style="width: 100%">
              <el-option v-for="c in clazzList" :key="c.id" :label="c.name" :value="c.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="院校学员">
            <el-radio-group v-model="student.isCollege">
              <el-radio :label="1">是</el-radio>
              <el-radio :label="0">否</el-radio>
            </el-radio-group>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>

    <template #footer>
      <el-button @click="dialogVisible = false">取消</el-button>
      <el-button type="primary" @click="save">保存</el-button>
    </template>
  </el-dialog>

  <!-- 违纪处理对话框 -->
  <el-dialog v-model="violationDialogVisible" title="违纪处理" width="700">
    <!-- 违纪历史记录 -->
    <div v-if="violationLogs.length > 0" style="margin-bottom: 20px;">
      <h4 style="margin-bottom: 10px;">违纪历史记录</h4>
      <el-table :data="violationLogs" border size="small" max-height="300">
        <el-table-column prop="operator" label="操作人" width="100" align="center" />
        <el-table-column prop="reason" label="违纪原因" min-width="160" />
        <el-table-column label="违纪课程" min-width="160">
          <template #default="scope">{{ scope.row.courseName || scope.row.course_name || '-' }}</template>
        </el-table-column>
        <el-table-column prop="score" label="扣分值" width="80" align="center" />
        <el-table-column label="操作时间" min-width="170" align="center">
          <template #default="scope">{{ scope.row.createTime || scope.row.create_time || '-' }}</template>
        </el-table-column>
      </el-table>
    </div>
    <div v-else style="margin-bottom: 20px; color: #909399; text-align: center; padding: 20px 0;">
      暂无违纪历史记录
    </div>

    <el-form :model="violationForm" label-width="100px">
      <el-form-item label="违纪原因">
        <el-select v-model="violationForm.reason" placeholder="请选择预设原因" clearable filterable allow-create
          default-first-option style="width: 100%" @change="onViolationReasonChange">
          <el-option v-for="r in violationReasons" :key="r.id" :label="r.label" :value="r.label" />
        </el-select>
        <div style="color: #909399; font-size: 12px; margin-top: 4px;">可选择预设原因，也可手动输入自定义原因</div>
      </el-form-item>
      <el-form-item label="违纪课程">
        <el-select v-model="violationForm.courseId" placeholder="请选择违纪课程" clearable filterable style="width: 100%">
          <el-option v-for="course in violationCourses" :key="course.id" :label="course.name" :value="course.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="扣分值">
        <el-input-number v-model="violationForm.score" :min="1" :max="100" />
      </el-form-item>
    </el-form>

    <template #footer>
      <el-button @click="violationDialogVisible = false">取消</el-button>
      <el-button type="primary" @click="submitViolation">确认</el-button>
    </template>
  </el-dialog>

</template>

<style scoped>
.container {
  margin: 12px 0;
}
</style>
