<template>
  <div>
    <!-- 搜索栏 -->
    <el-card style="margin-bottom: 20px">
      <el-form :inline="true">
        <el-form-item label="学员姓名">
          <el-input v-model="searchForm.studentName" placeholder="学员姓名" clearable />
        </el-form-item>
        <el-form-item label="审批状态">
          <el-select v-model="searchForm.status" placeholder="选择状态" clearable>
            <el-option label="待班主任审批" :value="0" />
            <el-option label="待主管审批" :value="1" />
            <el-option label="已通过" :value="2" />
            <el-option label="已驳回" :value="3" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="search">查询</el-button>
          <el-button @click="reset">重置</el-button>
          <el-button type="success" @click="showAddDialog">提交请假申请</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 请假列表 -->
    <el-card>
      <el-table :data="tableData" border stripe>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="studentName" label="学员姓名" />
        <el-table-column prop="clazzName" label="班级" />
        <el-table-column prop="reason" label="请假原因" show-overflow-tooltip />
        <el-table-column prop="days" label="天数" width="60" />
        <el-table-column prop="startDate" label="开始日期" width="120" />
        <el-table-column prop="endDate" label="结束日期" width="120" />
        <el-table-column prop="status" label="审批状态" width="120">
          <template #default="scope">
            <el-tag v-if="scope.row.status === 0" type="warning">待班主任审批</el-tag>
            <el-tag v-else-if="scope.row.status === 1" type="warning">待主管审批</el-tag>
            <el-tag v-else-if="scope.row.status === 2" type="success">已通过</el-tag>
            <el-tag v-else type="danger">已驳回</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="currentApproverName" label="当前审批人" />
        <el-table-column label="操作" width="200">
          <template #default="scope">
            <el-button type="text" @click="showDetail(scope.row)">详情</el-button>
            <template v-if="canApprove(scope.row)">
              <el-button
                type="text"
                style="color: #67C23A"
                @click="showApproveDialog(scope.row, 1)"
              >通过</el-button>
              <el-button
                type="text"
                style="color: #F56C6C"
                @click="showApproveDialog(scope.row, 2)"
              >驳回</el-button>
            </template>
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

    <!-- 新增请假对话框 -->
    <el-dialog title="提交请假申请" v-model="addDialogVisible" width="500px">
      <el-form :model="leaveForm" label-width="100px">
        <el-form-item label="学员">
          <el-select v-model="leaveForm.studentId" filterable remote :remote-method="searchStudent" :loading="searchLoading" style="width: 100%">
            <el-option v-for="item in studentList" :key="item.id" :label="item.name + ' (' + (item.clazzName || '未分配班级') + ')'" :value="item.id" />
          </el-select>
        </el-form-item>
        <el-form-item label="请假原因">
          <el-input v-model="leaveForm.reason" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="开始日期">
          <el-date-picker v-model="leaveForm.startDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
        <el-form-item label="结束日期">
          <el-date-picker v-model="leaveForm.endDate" type="date" value-format="YYYY-MM-DD" style="width: 100%" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="addDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit">提交</el-button>
      </template>
    </el-dialog>

    <!-- 详情对话框 -->
    <el-dialog title="请假详情" v-model="detailDialogVisible" width="600px">
      <el-descriptions :column="2" border>
        <el-descriptions-item label="学员姓名">{{ detailData.studentName }}</el-descriptions-item>
        <el-descriptions-item label="班级">{{ detailData.clazzName }}</el-descriptions-item>
        <el-descriptions-item label="请假天数">{{ detailData.days }}天</el-descriptions-item>
        <el-descriptions-item label="审批状态">
          <el-tag v-if="detailData.status === 0" type="warning">待班主任审批</el-tag>
          <el-tag v-else-if="detailData.status === 1" type="warning">待主管审批</el-tag>
          <el-tag v-else-if="detailData.status === 2" type="success">已通过</el-tag>
          <el-tag v-else type="danger">已驳回</el-tag>
        </el-descriptions-item>
        <el-descriptions-item label="开始日期">{{ detailData.startDate }}</el-descriptions-item>
        <el-descriptions-item label="结束日期">{{ detailData.endDate }}</el-descriptions-item>
        <el-descriptions-item label="请假原因" :span="2">{{ detailData.reason }}</el-descriptions-item>
        <el-descriptions-item v-if="detailData.rejectReason" label="驳回原因" :span="2" style="color: red">
          {{ detailData.rejectReason }}
        </el-descriptions-item>
      </el-descriptions>

      <el-timeline style="margin-top: 20px">
        <el-timeline-item
          v-for="(item, index) in approvalHistory"
          :key="index"
          :timestamp="item.createTime"
          :color="item.action === 1 ? '#67C23A' : '#F56C6C'"
        >
          {{ item.approverName }} -
          <span v-if="item.action === 1">✅ 通过</span>
          <span v-else>❌ 驳回</span>
          <span v-if="item.comment">：{{ item.comment }}</span>
        </el-timeline-item>
      </el-timeline>
    </el-dialog>

    <!-- 审批对话框 -->
    <el-dialog :title="approveTitle" v-model="approveDialogVisible" width="400px">
      <el-alert v-if="approveAction === 2" title="驳回后不可撤销" type="warning" :closable="false" show-icon style="margin-bottom: 15px" />
      <el-form>
        <el-form-item label="当前审批人">
          <el-tag>{{ approveCurrentApprover }}</el-tag>
        </el-form-item>
        <el-form-item label="审批意见">
          <el-input v-model="approveComment" type="textarea" :rows="3" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="approveDialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleApprove">确认</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { leavePageAPI, leaveSubmitAPI, leaveGetInfoAPI, leaveApproveAPI, leaveGetApprovalsAPI } from '@/api/leave.js'
import { queryPageApi as stuPageAPI } from '@/api/stu.js'
import { getLoginUser, getRoles, hasAnyPermission } from '@/utils/auth.js'

const searchForm = reactive({ studentName: '', status: '' })
const page = ref(1)
const pageSize = ref(10)
const total = ref(0)
const tableData = ref([])
const studentList = ref([])
const searchLoading = ref(false)
const addDialogVisible = ref(false)
const leaveForm = reactive({ studentId: '', reason: '', startDate: '', endDate: '' })
const detailDialogVisible = ref(false)
const detailData = ref({})
const approvalHistory = ref([])
const approveDialogVisible = ref(false)
const approveTitle = ref('')
const approveAction = ref(1)
const approveLeaveId = ref('')
const approveComment = ref('')
const approveCurrentApprover = ref('')

const canApprove = (row) => {
  if (row.status !== 0 && row.status !== 1) return false
  if (!hasAnyPermission(['leave:approve_head', 'leave:approve_manager'])) return false
  const user = getLoginUser()
  if (!user?.id) return false
  if (getRoles().includes('SUPER_ADMIN')) return true
  return user.id === row.currentApproverId
}

const getTableData = async () => {
  const params = { ...searchForm, page: page.value, pageSize: pageSize.value }
  const res = await leavePageAPI(params)
  if (res.code) {
    tableData.value = res.data.rows || []
    total.value = res.data.total || 0
  }
}

const getStudentList = async (name = '') => {
  searchLoading.value = true
  try {
    const res = await stuPageAPI(name, '', '', 1, 50)
    if (res.code) {
      studentList.value = res.data.rows || []
    }
  } finally {
    searchLoading.value = false
  }
}

const searchStudent = (query) => {
  if (query) {
    getStudentList(query)
  } else {
    getStudentList()
  }
}

const search = () => { page.value = 1; getTableData() }
const reset = () => {
  searchForm.studentName = ''
  searchForm.status = ''
  page.value = 1
  getTableData()
}

const showAddDialog = () => {
  leaveForm.studentId = ''
  leaveForm.reason = ''
  leaveForm.startDate = ''
  leaveForm.endDate = ''
  getStudentList() // 打开对话框时加载学员列表
  addDialogVisible.value = true
}

const handleSubmit = async () => {
  await leaveSubmitAPI(leaveForm)
  addDialogVisible.value = false
  ElMessage.success('请假申请已提交')
  getTableData()
}

const showDetail = async (row) => {
  const res = await leaveGetInfoAPI(row.id)
  if (res.code) {
    detailData.value = res.data
  }
  const res2 = await leaveGetApprovalsAPI(row.id)
  if (res2.code) {
    approvalHistory.value = res2.data || []
  }
  detailDialogVisible.value = true
}

const showApproveDialog = (row, action) => {
  approveLeaveId.value = row.id
  approveAction.value = action
  approveTitle.value = action === 1 ? '审批通过' : '驳回申请'
  approveComment.value = ''
  approveCurrentApprover.value = row.currentApproverName || '未知'
  approveDialogVisible.value = true
}

const handleApprove = async () => {
  const user = getLoginUser()
  if (!user?.id) {
    ElMessage.error('请先登录')
    return
  }
  try {
    await leaveApproveAPI({
      leaveId: approveLeaveId.value,
      approverId: user.id,
      approverName: user.name,
      action: approveAction.value,
      comment: approveComment.value
    })
    approveDialogVisible.value = false
    ElMessage.success(approveAction.value === 1 ? '审批通过' : '已驳回')
    getTableData()
  } catch (error) {
    ElMessage.error(error.message || '审批失败，请稍后重试')
  }
}

const handleSizeChange = (val) => { pageSize.value = val; getTableData() }
const handleCurrentChange = (val) => { page.value = val; getTableData() }

onMounted(() => {
  getTableData()
})
</script>
