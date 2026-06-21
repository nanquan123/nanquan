<script setup>
import { onMounted, ref } from 'vue'
import { queryPageApi } from '@/api/log'

const logList = ref([])
const currentPage = ref(1)
const pageSize = ref(15)
const total = ref(0)
const background = ref(true)
const loading = ref(false)

const queryPage = async () => {
  loading.value = true
  try {
    const result = await queryPageApi(currentPage.value, pageSize.value)
    if (result.code) {
      logList.value = result.data.rows
      total.value = result.data.total
    }
  } finally {
    loading.value = false
  }
}

const handleSizeChange = () => queryPage()
const handleCurrentChange = () => queryPage()

const hasDeveloperText = (value) => /[A-Za-z]+[\w.]*|\(|\)|=|\[|\]|\{|\}/.test(String(value || ''))

const operationText = (row) => {
  const operation = row.operation || '操作'
  const category = row.category || ''
  return operation.includes(category) ? operation : `${operation}${category}`
}

const contentText = (row) => {
  if (row.changeContent && !hasDeveloperText(row.changeContent)) {
    return row.changeContent
  }
  const name = row.objectName || '相关数据'
  return `${operationText(row)}：${name}`
}

onMounted(queryPage)
</script>

<template>
  <h1>日志管理</h1>
  <div class="container">
    <el-table :data="logList" border v-loading="loading">
      <el-table-column prop="operateEmpName" label="操作人" width="120" align="center" />
      <el-table-column prop="operateTime" label="操作时间" width="190" align="center" />
      <el-table-column label="什么操作" width="140" align="center">
        <template #default="scope">{{ operationText(scope.row) }}</template>
      </el-table-column>
      <el-table-column label="操作内容" min-width="420" show-overflow-tooltip>
        <template #default="scope">{{ contentText(scope.row) }}</template>
      </el-table-column>
    </el-table>
  </div>

  <div class="container">
    <el-pagination
      v-model:current-page="currentPage"
      v-model:page-size="pageSize"
      :page-sizes="[10, 15, 20, 30]"
      :background="background"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
    />
  </div>
</template>

<style scoped>
.container {
  margin: 12px 0;
}
</style>
