<template>
  <div style="max-width: 520px; margin: 50px auto; padding: 20px;">
    <el-card>
      <template #header>
        <div style="text-align: center;">
          <h2 style="margin: 0;">📱 学员自助签到</h2>
          <p style="margin: 5px 0 0; color: #999; font-size: 13px;">无需登录，输入姓名即可签到</p>
        </div>
      </template>

      <!-- 签到方式切换 -->
      <el-radio-group v-model="signMode" style="width: 100%; margin-bottom: 20px; display: flex; justify-content: center;">
        <el-radio-button :value="2">📷 扫码签到</el-radio-button>
        <el-radio-button :value="3">🔢 签到码签到</el-radio-button>
      </el-radio-group>

      <!-- 扫码签到 -->
      <div v-if="signMode === 2">
        <el-alert title="扫码签到" type="success" :closable="false" show-icon style="margin-bottom: 20px;">
          <template #default>
            <span v-if="courseIdFromUrl">课程已自动识别，请确认信息后签到</span>
            <span v-else>请通过扫描老师展示的二维码进入此页面</span>
          </template>
        </el-alert>

        <el-form label-width="100px" v-if="courseIdFromUrl">
          <el-form-item label="课程编号">
            <el-tag type="success">{{ courseIdFromUrl }}</el-tag>
          </el-form-item>
          <el-form-item label="学员姓名">
            <el-select v-model="studentId" filterable remote :remote-method="searchStudent" :loading="searchLoading" placeholder="请输入您的姓名搜索" style="width: 100%">
              <el-option v-for="item in studentList" :key="item.id" :label="item.name + ' (' + (item.clazzName || '未分配班级') + ')'" :value="item.id" />
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" size="large" style="width: 100%" @click="handleScanSign" :disabled="!studentId" :loading="signing">
              ✅ 确认签到
            </el-button>
          </el-form-item>
        </el-form>
        <el-empty v-else description="请通过扫描二维码进入" />
      </div>

      <!-- 签到码签到 -->
      <div v-if="signMode === 3">
        <el-alert title="签到码签到" type="info" :closable="false" show-icon style="margin-bottom: 20px;">
          <template #default>
            请输入老师公布的6位签到码完成签到
          </template>
        </el-alert>

        <el-form label-width="100px">
          <el-form-item label="签到码">
            <el-input v-model="signCode" placeholder="请输入6位签到码" maxlength="6" style="width: 100%; font-size: 20px; letter-spacing: 4px; text-align: center;">
              <template #prefix>🔢</template>
            </el-input>
          </el-form-item>
          <el-form-item label="学员姓名">
            <el-select v-model="studentId" filterable remote :remote-method="searchStudent" :loading="searchLoading" placeholder="请输入您的姓名搜索" style="width: 100%">
              <el-option v-for="item in studentList" :key="item.id" :label="item.name + ' (' + (item.clazzName || '未分配班级') + ')'" :value="item.id" />
            </el-select>
          </el-form-item>
          <el-form-item>
            <el-button type="primary" size="large" style="width: 100%" @click="handleCodeSign" :disabled="!studentId || signCode.length !== 6" :loading="signing">
              ✅ 确认签到
            </el-button>
          </el-form-item>
        </el-form>
      </div>

      <!-- 签到结果 -->
      <el-alert
        v-if="signResult"
        :title="signResult.success ? '🎉 签到成功！' : '❌ 签到失败'"
        :type="signResult.success ? 'success' : 'error'"
        :description="signResult.message"
        show-icon
        :closable="false"
        style="margin-top: 20px;"
      />

      <!-- 重新签到按钮 -->
      <el-button v-if="signResult" style="margin-top: 15px; width: 100%;" @click="resetSign">重新签到</el-button>

      <!-- 返回首页 -->
      <div style="text-align: center; margin-top: 20px;">
        <el-link type="info" href="/login">← 返回登录页</el-link>
      </div>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { useRoute } from 'vue-router'
import { scanSignAPI, codeSignAPI } from '@/api/attendance.js'
import { publicSearchStudentApi } from '@/api/stu.js'

const route = useRoute()

const signMode = ref(route.query.courseId ? 2 : 3) // 有courseId默认扫码签到，否则签到码签到
const courseIdFromUrl = ref('')
const signCode = ref('')
const studentId = ref('')
const studentList = ref([])
const searchLoading = ref(false)
const signing = ref(false)
const signResult = ref(null)

onMounted(() => {
  // 从URL参数获取课程ID（扫码签到）
  if (route.query.courseId) {
    courseIdFromUrl.value = route.query.courseId
    signMode.value = 2
  }
})

// 重置签到状态
const resetSign = () => {
  signResult.value = null
  studentId.value = ''
  signCode.value = ''
}

const searchStudent = async (query) => {
  searchLoading.value = true
  try {
    const res = await publicSearchStudentApi(query, 1, 50)
    if (res.code) {
      studentList.value = res.data.rows || []
    }
  } finally {
    searchLoading.value = false
  }
}

const handleScanSign = async () => {
  try {
    const res = await scanSignAPI(courseIdFromUrl.value, studentId.value)
    if (res.code) {
      signResult.value = { success: true, message: '您已成功签到！' }
    } else {
      signResult.value = { success: false, message: res.msg || '签到失败' }
    }
  } catch (e) {
    signResult.value = { success: false, message: e.message || '签到异常' }
  }
}

const handleCodeSign = async () => {
  try {
    const res = await codeSignAPI({ code: signCode.value, studentId: studentId.value })
    if (res.code) {
      signResult.value = { success: true, message: '您已成功签到！' }
    } else {
      signResult.value = { success: false, message: res.msg || '签到失败' }
    }
  } catch (e) {
    signResult.value = { success: false, message: e.message || '签到异常' }
  }
}
</script>
