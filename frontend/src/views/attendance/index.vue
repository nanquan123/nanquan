<template>
  <div>
    <!-- 搜索栏：按班级查询 -->
    <el-card style="margin-bottom: 20px">
      <el-form :inline="true">
        <el-form-item label="班级">
          <el-select v-model="clazzId" placeholder="选择班级" clearable style="width: 200px" @change="onClazzChange">
            <el-option v-for="item in clazzList" :key="item.id" :label="item.name" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="课程" v-if="clazzId">
          <el-select v-model="courseId" placeholder="选择课程" clearable style="width: 300px">
            <el-option v-for="item in courseList" :key="item.id" :label="item.name + ' (' + item.courseDate + ')'" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="queryAttendance">查询考勤</el-button>
          <el-button @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 班级考勤概况（默认展示所有班级分页） -->
    <el-card v-if="!courseId" style="margin-bottom: 20px">
      <template #header>
        <span>班级考勤概况</span>
      </template>

      <el-table :data="clazzAttendanceStats" border stripe v-loading="loading">
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="clazzName" label="班级" />
        <el-table-column prop="courseName" label="课程" />
        <el-table-column prop="courseDate" label="日期" width="120" />
        <el-table-column prop="normalCount" label="正常" width="80">
          <template #default="scope"><el-tag size="small" type="success">{{ scope.row.normalCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="lateCount" label="迟到" width="80">
          <template #default="scope"><el-tag size="small" type="warning">{{ scope.row.lateCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="earlyCount" label="早退" width="80">
          <template #default="scope"><el-tag size="small" type="warning">{{ scope.row.earlyCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="absentCount" label="缺勤" width="80">
          <template #default="scope"><el-tag size="small" type="danger">{{ scope.row.absentCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="leaveCount" label="请假" width="80">
          <template #default="scope"><el-tag size="small" type="primary">{{ scope.row.leaveCount }}</el-tag></template>
        </el-table-column>
        <el-table-column label="操作" width="120">
          <template #default="scope">
            <el-button type="text" @click="viewCourseDetail(scope.row.courseId)">查看详情</el-button>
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

    <!-- 签到操作（选择具体课程后显示） -->
    <el-card v-if="courseId" style="margin-bottom: 20px">
      <el-button v-permission="'attendance:start'" type="success" @click="handleStartSign(1)">发起签到（班主任代签）</el-button>
      <el-button v-permission="'attendance:start'" type="warning" @click="handleStartSign(2)">发起签到（扫码签到）</el-button>
      <el-button v-permission="'attendance:start'" type="info" @click="handleStartSign(3)">发起签到（签到码）</el-button>
      <el-button v-permission="'attendance:end'" type="danger" :disabled="signClosedByTime" @click="handleEndSign">结束签到</el-button>
      <el-button style="margin-left: 10px" @click="backToOverview">← 返回概况</el-button>

      <!-- 签到码展示 -->
      <span v-if="signCode" style="margin-left: 20px; font-size: 18px; color: #409EFF; font-weight: bold;">
        签到码：{{ signCode }}
      </span>

      <!-- 扫码签到二维码展示 -->
      <div v-if="showQRCode" style="margin-top: 15px; text-align: center;">
        <p style="margin-bottom: 10px; color: #666;">请学生使用手机扫描下方二维码签到：</p>
        <div ref="qrCodeRef" style="display: inline-block; padding: 10px; background: #fff; border: 1px solid #ddd;"></div>
        <p style="margin-top: 10px; color: #999; font-size: 12px;">扫码后自动识别课程并完成签到</p>
      </div>
    </el-card>

    <!-- 考勤列表（选择具体课程后显示） -->
    <el-card style="margin-top: 20px" v-if="attendanceList.length > 0">
      <template #header>
        <span>考勤列表 - {{ currentCourseName }}</span>
        <el-button v-permission="'attendance:batch_sign'" style="float: right" type="primary" size="small" @click="showBatchSignDialog">批量签到</el-button>
      </template>

      <el-table :data="attendanceList" border stripe>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="studentName" label="学员姓名" />
        <el-table-column prop="status" label="考勤状态" width="120">
          <template #default="scope">
            <el-tag v-if="scope.row.status === 0" type="info">未签到</el-tag>
            <el-tag v-else-if="scope.row.status === 1" type="success">正常</el-tag>
            <el-tag v-else-if="scope.row.status === 2" type="warning">迟到</el-tag>
            <el-tag v-else-if="scope.row.status === 3" type="warning">早退</el-tag>
            <el-tag v-else-if="scope.row.status === 4" type="danger">缺勤</el-tag>
            <el-tag v-else type="primary">请假</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="signType" label="签到方式" width="120">
          <template #default="scope">
            <span v-if="scope.row.signType === 1">班主任代签</span>
            <span v-else-if="scope.row.signType === 2">扫码签到</span>
            <span v-else-if="scope.row.signType === 3">签到码签到</span>
            <span v-else>-</span>
          </template>
        </el-table-column>
        <el-table-column prop="signTime" label="签到时间" width="180" />
        <el-table-column label="操作" width="180">
          <template #default="scope">
            <el-button
              v-if="scope.row.status === 0"
              v-permission="'attendance:sign'"
              type="text"
              @click="handleSign(scope.row.studentId)"
            >签到</el-button>
            <el-button
              v-if="scope.row.status === 0"
              v-permission="'attendance:sign'"
              type="text"
              style="color: #E6A23C"
              @click="handleMarkLate(scope.row.studentId)"
            >标记迟到</el-button>
            <span v-if="scope.row.status !== 0 && scope.row.status !== 2 && scope.row.status !== 3">-</span>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 批量签到对话框 -->
    <el-dialog title="批量签到" v-model="batchDialogVisible" width="400px">
      <el-checkbox :indeterminate="isIndeterminate" v-model="checkAll" @change="handleCheckAllChange">
        全选
      </el-checkbox>
      <el-checkbox-group v-model="checkedStudents">
        <el-checkbox v-for="item in attendanceList" :key="item.studentId" :label="item.studentId">
          {{ item.studentName }}
        </el-checkbox>
      </el-checkbox-group>
      <template #footer>
        <el-button @click="batchDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleBatchSign">确认签到</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick, computed } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { coursePageAPI } from '@/api/course.js'
import { queryAllApi as clazzListAPI } from '@/api/clazz.js'
import {
  startSignAPI, endSignAPI, signAPI, batchSignAPI, getAttendanceByCourseAPI
} from '@/api/attendance.js'

const clazzId = ref('')
const courseId = ref('')
const clazzList = ref([])
const courseList = ref([])
const clazzAttendanceStats = ref([])
const attendanceList = ref([])
const signCode = ref('')
const showQRCode = ref(false)
const qrCodeRef = ref(null)
const batchDialogVisible = ref(false)
const checkedStudents = ref([])
const checkAll = ref(false)
const isIndeterminate = ref(false)
const currentCourseName = ref('')
const loading = ref(false)
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)

const selectedCourse = computed(() => courseList.value.find(c => c.id === courseId.value) || null)

const isCourseStarted = (course) => {
  if (!course?.courseDate || !course?.startTime) return false
  return new Date(`${course.courseDate}T${course.startTime}`) <= new Date()
}

const signClosedByTime = computed(() => isCourseStarted(selectedCourse.value))

const getClazzList = async () => {
  const res = await clazzListAPI()
  if (res.code) {
    clazzList.value = res.data || []
  }
}

const loadAllClazzAttendanceStats = async () => {
  loading.value = true
  try {
    const res = await coursePageAPI({ page: page.value, pageSize: pageSize.value })
    if (res.code) {
      const courses = res.data.rows || []
      courseList.value = courses
      total.value = res.data.total || 0

      const stats = []
      for (const course of courses) {
        const attRes = await getAttendanceByCourseAPI(course.id)
        if (attRes.code && attRes.data) {
          const list = attRes.data
          stats.push({
            courseId: course.id,
            clazzName: course.clazzName || '未知班级',
            courseName: course.name,
            courseDate: course.courseDate,
            normalCount: list.filter(a => a.status === 1).length,
            lateCount: list.filter(a => a.status === 2).length,
            earlyCount: list.filter(a => a.status === 3).length,
            absentCount: list.filter(a => a.status === 4).length,
            leaveCount: list.filter(a => a.status === 5).length
          })
        }
      }
      clazzAttendanceStats.value = stats
    }
  } finally {
    loading.value = false
  }
}

const onClazzChange = async () => {
  courseId.value = ''
  attendanceList.value = []
  signCode.value = ''
  showQRCode.value = false
  if (!clazzId.value) {
    loadAllClazzAttendanceStats()
    return
  }
  const res = await coursePageAPI({ clazzId: clazzId.value, page: 1, pageSize: 100 })
  if (res.code) {
    courseList.value = res.data.rows || []
    const stats = []
    for (const course of courseList.value) {
      const attRes = await getAttendanceByCourseAPI(course.id)
      if (attRes.code && attRes.data) {
        const list = attRes.data
        stats.push({
          courseId: course.id,
          clazzName: course.clazzName || '未知班级',
          courseName: course.name,
          courseDate: course.courseDate,
          normalCount: list.filter(a => a.status === 1).length,
          lateCount: list.filter(a => a.status === 2).length,
          earlyCount: list.filter(a => a.status === 3).length,
          absentCount: list.filter(a => a.status === 4).length,
          leaveCount: list.filter(a => a.status === 5).length
        })
      }
    }
    clazzAttendanceStats.value = stats
    total.value = stats.length
  }
}

const viewCourseDetail = (id) => {
  courseId.value = id
  queryAttendance()
}

const backToOverview = () => {
  courseId.value = ''
  attendanceList.value = []
  signCode.value = ''
  showQRCode.value = false
}

const queryAttendance = async () => {
  if (!courseId.value) {
    ElMessage.warning('请选择课程')
    return
  }
  const res = await getAttendanceByCourseAPI(courseId.value)
  if (res.code) {
    attendanceList.value = res.data || []
    const course = courseList.value.find(c => c.id === courseId.value)
    currentCourseName.value = course ? course.name : ''
  }
}

const resetQuery = () => {
  clazzId.value = ''
  courseId.value = ''
  courseList.value = []
  attendanceList.value = []
  signCode.value = ''
  showQRCode.value = false
  page.value = 1
  loadAllClazzAttendanceStats()
}

const handleStartSign = async (signType) => {
  if (!courseId.value) {
    ElMessage.warning('请先选择课程')
    return
  }
  const res = await startSignAPI(courseId.value, signType)
  if (res.code) {
    signCode.value = res.data
    showQRCode.value = false

    if (signType === 3) {
      // 签到码模式：展示签到码
      ElMessage.success('签到已发起，签到码：' + res.data)
    } else if (signType === 2) {
      // 扫码签到模式：展示二维码
      showQRCode.value = true
      ElMessage.success('扫码签到已发起，请学生扫码签到')
      // 生成二维码（使用qrcode库）
      nextTick(() => {
        generateQRCode()
      })
    } else {
      ElMessage.success('班主任代签已发起')
    }
    queryAttendance()
  }
}

// 生成二维码（扫码签到用）
const generateQRCode = () => {
  // 动态加载qrcode库
  if (typeof QRCode === 'undefined') {
    const script = document.createElement('script')
    script.src = 'https://cdn.jsdelivr.net/npm/qrcodejs@1.0.0/qrcode.min.js'
    script.onload = () => {
      createQRCodeInstance()
    }
    document.head.appendChild(script)
  } else {
    createQRCodeInstance()
  }
}

const createQRCodeInstance = () => {
  if (qrCodeRef.value) {
    qrCodeRef.value.innerHTML = ''
    // 二维码内容：扫码签到URL，包含课程ID
    const scanUrl = window.location.origin + '/student-sign?courseId=' + courseId.value
    new QRCode(qrCodeRef.value, {
      text: scanUrl,
      width: 200,
      height: 200,
      colorDark: '#000000',
      colorLight: '#ffffff',
      correctLevel: QRCode.CorrectLevel.H
    })
  }
}

const handleSign = async (studentId) => {
  await signAPI({ courseId: courseId.value, studentId, signType: 1 })
  ElMessage.success('签到成功')
  queryAttendance()
}

const handleMarkLate = async (studentId) => {
  await signAPI({ courseId: courseId.value, studentId, signType: 1, status: 2 })
  ElMessage.success('已标记为迟到')
  queryAttendance()
}

const showBatchSignDialog = () => {
  checkedStudents.value = []
  checkAll.value = false
  isIndeterminate.value = false
  batchDialogVisible.value = true
}

const handleCheckAllChange = (val) => {
  checkedStudents.value = val ? attendanceList.value.map(item => item.studentId) : []
  isIndeterminate.value = false
}

const handleBatchSign = async () => {
  if (checkedStudents.value.length === 0) {
    ElMessage.warning('请选择要签到的学员')
    return
  }
  await batchSignAPI({ courseId: courseId.value, studentIds: checkedStudents.value })
  ElMessage.success('批量签到成功')
  batchDialogVisible.value = false
  queryAttendance()
}

const handleEndSign = async () => {
  await ElMessageBox.confirm('确认结束签到？未签到学生将自动标记为缺勤', '提示', { type: 'warning' })
  await endSignAPI(courseId.value)
  ElMessage.success('签到已结束')
  signCode.value = ''
  showQRCode.value = false
  queryAttendance()
}

const handleSizeChange = (val) => { pageSize.value = val; loadAllClazzAttendanceStats() }
const handleCurrentChange = (val) => { page.value = val; loadAllClazzAttendanceStats() }

onMounted(() => {
  getClazzList()
  loadAllClazzAttendanceStats()
})
</script>
