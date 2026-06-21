<template>
  <div>
    <!-- 欢迎横幅 -->
    <el-card style="margin-bottom: 20px">
      <h2>欢迎使用 Tlias 智能学习辅助系统</h2>
      <p>当前登录：{{ loginName }}</p>
    </el-card>

    <el-row :gutter="20">
      <!-- 待办任务 -->
      <el-col :span="12">
        <el-card>
          <template #header>
            <span>
              <el-icon><Bell /></el-icon> 待办任务
              <el-tag v-if="pendingCount > 0" type="danger" style="margin-left: 10px">
                {{ pendingCount }} 条待办
              </el-tag>
            </span>
          </template>

          <el-empty v-if="pendingTasks.length === 0" description="暂无待办任务" />

          <el-timeline v-else>
            <el-timeline-item
              v-for="task in pendingTasks"
              :key="task.id"
              :timestamp="task.createTime"
              type="warning"
            >
              <el-link v-if="task.bizType === 'LEAVE_APPROVAL'" type="primary" @click="$router.push('/leave')">
                <strong>{{ task.title }}</strong>
              </el-link>
              <strong v-else>{{ task.title }}</strong>
              <br />
              <el-tag size="small" type="info">{{ task.bizType === 'LEAVE_APPROVAL' ? '请假审批' : task.bizType }}</el-tag>
            </el-timeline-item>
          </el-timeline>
        </el-card>
      </el-col>

      <!-- 系统消息 -->
      <el-col :span="12">
        <el-card>
          <template #header>
            <span>
              <el-icon><Message /></el-icon> 系统消息
            </span>
          </template>

          <el-empty v-if="notifications.length === 0" description="暂无系统消息" />

          <el-timeline v-else>
            <el-timeline-item
              v-for="(msg, index) in notifications"
              :key="index"
              :timestamp="msg.createTime"
              :color="msg.type === 'approve' ? '#67C23A' : '#F56C6C'"
            >
              <strong>{{ msg.title }}</strong>
              <br />
              <span>{{ msg.content }}</span>
            </el-timeline-item>
          </el-timeline>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { Bell, Message } from '@element-plus/icons-vue'
import { getPendingTasksAPI, countPendingTasksAPI } from '@/api/task.js'

const loginName = ref('')
const pendingTasks = ref([])
const pendingCount = ref(0)
const notifications = ref([])

onMounted(() => {
  const loginUser = JSON.parse(localStorage.getItem('loginUser'))
  if (loginUser && loginUser.name) {
    loginName.value = loginUser.name
    loadPendingTasks(loginUser.id)
  }
})

const loadPendingTasks = async (userId) => {
  // 加载待办列表
  const res = await getPendingTasksAPI(userId)
  if (res.code) {
    pendingTasks.value = res.data || []
  }

  // 加载待办数量
  const countRes = await countPendingTasksAPI(userId)
  if (countRes.code) {
    pendingCount.value = countRes.data.count || 0
  }

  // 模拟系统消息（实际应从后端获取）
  // 这里可以从请假审批通过的记录中获取
  notifications.value = [
    {
      title: '系统通知',
      content: '欢迎使用Tlias智能学习辅助系统',
      createTime: new Date().toLocaleString(),
      type: 'info'
    }
  ]
}
</script>
