<template>
  <div>
    <!-- 搜索栏 -->
    <el-card style="margin-bottom: 20px">
      <el-form :inline="true" :model="searchForm">
        <el-form-item label="课程名称">
          <el-input v-model="searchForm.name" placeholder="课程名称" clearable />
        </el-form-item>
        <el-form-item label="班级">
          <el-select v-model="searchForm.clazzId" placeholder="选择班级" clearable>
            <el-option v-for="item in clazzList" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="日期范围">
          <el-date-picker
            v-model="dateRange"
            type="daterange"
            range-separator="至"
            start-placeholder="开始日期"
            end-placeholder="结束日期"
            value-format="yyyy-MM-dd"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="search">查询</el-button>
          <el-button @click="reset">重置</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 操作按钮 -->
    <el-card>
      <el-button v-permission="'course:create'" type="primary" @click="showAddDialog">新增课程</el-button>
    </el-card>

    <!-- 课程列表 -->
    <el-card style="margin-top: 20px">
      <el-table :data="tableData" border stripe>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="name" label="课程名称" />
        <el-table-column prop="clazzName" label="授课班级" />
        <el-table-column prop="teacherName" label="授课教师" />
        <el-table-column prop="courseDate" label="上课日期" width="120" />
        <el-table-column prop="startTime" label="上课时间" width="100" />
        <el-table-column prop="endTime" label="下课时间" width="100" />
        <el-table-column prop="room" label="教室" />
        <el-table-column prop="status" label="课程状态" width="100">
          <template #default="scope">
            <el-tag v-if="scope.row.status === 0" type="info">未开始</el-tag>
            <el-tag v-else-if="scope.row.status === 1" type="warning">进行中</el-tag>
            <el-tag v-else-if="scope.row.status === 2" type="success">已结束</el-tag>
            <el-tag v-else type="danger">已取消</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="260">
          <template #default="scope">
            <el-button type="text" @click="showDetailDialog(scope.row)">详情</el-button>
            <el-button v-permission="'course:update'" type="text" :disabled="courseStarted(scope.row)" @click="showEditDialog(scope.row)">修改</el-button>
            <el-button v-permission="'course:delete'" type="text" style="color: red" @click="handleDelete(scope.row.id)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        style="margin-top: 20px"
        v-model:current-page="page"
        v-model:page-size="pageSize"
        :total="total"
        :page-sizes="[5, 10, 15, 20]"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleSizeChange"
        @current-change="handleCurrentChange"
      />
    </el-card>

    <!-- 新增/修改对话框 -->
    <el-dialog :title="dialogTitle" v-model="dialogVisible" width="500px">
      <el-form :model="courseForm.value" label-width="100px">
        <el-form-item label="课程名称">
          <el-input v-model="courseForm.name" />
        </el-form-item>
        <el-form-item label="授课班级">
          <el-select v-model="courseForm.clazzId" style="width: 100%">
            <el-option v-for="item in clazzList" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="授课教师">
          <el-select v-model="courseForm.teacherId" style="width: 100%">
            <el-option v-for="item in teacherList" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="上课日期">
          <el-date-picker v-model="courseForm.courseDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="上课时间">
          <el-time-picker v-model="courseForm.startTime" format="HH:mm" value-format="HH:mm:ss" style="width: 100%" />
        </el-form-item>
        <el-form-item label="下课时间">
          <el-time-picker v-model="courseForm.endTime" format="HH:mm" value-format="HH:mm:ss" style="width: 100%" />
        </el-form-item>
        <el-form-item label="教室">
          <el-input v-model="courseForm.room" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSave">保存</el-button>
      </template>
    </el-dialog>

    <el-dialog title="课程详情" v-model="detailVisible" width="760px">
      <el-descriptions :column="2" border>
        <el-descriptions-item label="课程名称">{{ detailCourse.name }}</el-descriptions-item>
        <el-descriptions-item label="授课班级">{{ detailCourse.clazzName }}</el-descriptions-item>
        <el-descriptions-item label="授课教师">{{ detailCourse.teacherName }}</el-descriptions-item>
        <el-descriptions-item label="上课时间">{{ detailCourse.courseDate }} {{ detailCourse.startTime }} - {{ detailCourse.endTime }}</el-descriptions-item>
      </el-descriptions>

      <el-divider content-position="left">报名学生</el-divider>
      <el-table :data="detailStudents" border size="small" max-height="260">
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="name" label="姓名" />
        <el-table-column prop="no" label="学号" />
        <el-table-column prop="phone" label="手机号" />
      </el-table>

      <el-divider content-position="left">修改历史</el-divider>
      <el-table :data="detailLogs" border size="small" max-height="220">
        <el-table-column prop="operatorName" label="修改人" width="120" />
        <el-table-column prop="operateTime" label="操作时间" width="180" />
        <el-table-column prop="changeContent" label="修改内容" min-width="180">
          <template #default="scope">{{ scope.row.changeContent || scope.row.methodParams || '-' }}</template>
        </el-table-column>
      </el-table>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { coursePageAPI, courseSaveAPI, courseUpdateAPI, courseDeleteAPI, courseGetInfoAPI, courseStudentsAPI, courseLogsAPI } from '@/api/course.js'
import { queryAllApi as clazzListAPI } from '@/api/clazz.js'
import { queryCourseTeachersApi } from '@/api/emp.js'

const searchForm = ref({ name: '', clazzId: '' })
const dateRange = ref([])
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)
const tableData = ref([])
const clazzList = ref([])
const teacherList = ref([])
const dialogVisible = ref(false)
const dialogTitle = ref('')
const courseForm = ref({
  name: '', clazzId: '', teacherId: '',
  courseDate: '', startTime: '', endTime: '', room: ''
})
const isEdit = ref(false)
const detailVisible = ref(false)
const detailCourse = ref({})
const detailStudents = ref([])
const detailLogs = ref([])

const courseStarted = (row) => {
  if (!row?.courseDate || !row?.startTime) return false
  return new Date(`${row.courseDate}T${row.startTime}`) <= new Date()
}

const getTableData = async () => {
  const params = {
    ...searchForm.value,
    begin: dateRange.value ? dateRange.value[0] : '',
    end: dateRange.value ? dateRange.value[1] : '',
    page: page.value,
    pageSize: pageSize.value
  }
  const res = await coursePageAPI(params)
  if (res.code) {
    tableData.value = res.data.rows || res.data.list || []
    total.value = res.data.total || 0
  }
}

const getClazzList = async () => {
  const res = await clazzListAPI()
  if (res.code) {
    clazzList.value = res.data || []
  }
}

const getTeacherList = async () => {
  const res = await queryCourseTeachersApi()
  if (res.code) {
    teacherList.value = res.data || []
  }
}

const search = () => { page.value = 1; getTableData() }
const reset = () => {
  searchForm.value = { name: '', clazzId: '' }
  dateRange.value = []
  page.value = 1
  getTableData()
}

const showAddDialog = () => {
  isEdit.value = false
  dialogTitle.value = '新增课程'
  courseForm.value = {
    name: '', clazzId: '', teacherId: '',
    courseDate: '', startTime: '', endTime: '', room: ''
  }
  dialogVisible.value = true
}

const showEditDialog = async (row) => {
  if (courseStarted(row)) {
    ElMessage.warning('课程已开始，不能再修改')
    return
  }
  isEdit.value = true
  dialogTitle.value = '修改课程'
  const res = await courseGetInfoAPI(row.id)
  if (res.code) {
    courseForm.value = { ...res.data }
  }
  dialogVisible.value = true
}

const showDetailDialog = async (row) => {
  detailCourse.value = row
  const [studentsRes, logsRes] = await Promise.all([courseStudentsAPI(row.id), courseLogsAPI(row.id)])
  detailStudents.value = studentsRes.code ? studentsRes.data || [] : []
  detailLogs.value = logsRes.code
    ? (logsRes.data || []).filter(log => log.changeContent && !String(log.changeContent).startsWith('Course('))
    : []
  detailVisible.value = true
}

const handleSave = async () => {
  if (isEdit.value) {
    await courseUpdateAPI(courseForm.value)
  } else {
    await courseSaveAPI(courseForm.value)
  }
  dialogVisible.value = false
  ElMessage.success(isEdit.value ? '修改成功' : '新增成功')
  getTableData()
}

const handleDelete = async (id) => {
  await ElMessageBox.confirm('确认删除该课程？', '提示', { type: 'warning' })
  await courseDeleteAPI(id)
  ElMessage.success('删除成功')
  getTableData()
}

const handleSizeChange = (val) => { pageSize.value = val; getTableData() }
const handleCurrentChange = (val) => { page.value = val; getTableData() }

onMounted(() => {
  getClazzList()
  getTeacherList()
  getTableData()
})
</script>
