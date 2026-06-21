<script setup>
import { onMounted, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getAllDictApi, addDictApi, updateDictApi, deleteDictApi } from '@/api/dict'

const dictList = ref([])
const loading = ref(false)

const queryAll = async () => {
  loading.value = true
  try {
    const result = await getAllDictApi()
    if (result.code) {
      dictList.value = result.data
    }
  } finally {
    loading.value = false
  }
}

// 新增/编辑对话框
const dialogVisible = ref(false)
const dialogTitle = ref('新增字典项')
const dictFormRef = ref()
const dictForm = ref({
  id: null,
  dictCode: 'violation_reason',
  label: '',
  value: '',
  score: 0,
  sort: 0
})
const rules = ref({
  dictCode: [{ required: true, message: '请输入字典编码', trigger: 'blur' }],
  label: [{ required: true, message: '请输入显示名称', trigger: 'blur' }],
  score: [{ required: true, message: '请输入分值', trigger: 'blur' }]
})

const addDict = () => {
  dialogVisible.value = true
  dialogTitle.value = '新增字典项'
  dictForm.value = {
    id: null,
    dictCode: 'violation_reason',
    label: '',
    value: '',
    score: 0,
    sort: 0
  }
  if (dictFormRef.value) dictFormRef.value.resetFields()
}

const editDict = (row) => {
  dialogVisible.value = true
  dialogTitle.value = '修改字典项'
  dictForm.value = { ...row }
}

const saveDict = async () => {
  if (!dictFormRef.value) return
  dictFormRef.value.validate(async (valid) => {
    if (!valid) return
    // 自动同步value为score的字符串形式
    dictForm.value.value = String(dictForm.value.score)
    let result
    if (dictForm.value.id) {
      result = await updateDictApi(dictForm.value)
    } else {
      result = await addDictApi(dictForm.value)
    }
    if (result.code) {
      ElMessage.success('保存成功')
      dialogVisible.value = false
      queryAll()
      return
    }
    ElMessage.error(result.msg)
  })
}

const deleteDict = (id) => {
  ElMessageBox.confirm('您确认删除该字典项吗?', '提示', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    type: 'warning'
  })
    .then(async () => {
      const result = await deleteDictApi(id)
      if (result.code) {
        ElMessage.success('删除成功')
        queryAll()
        return
      }
      ElMessage.error(result.msg)
    })
    .catch(() => ElMessage.info('您已取消删除'))
}

onMounted(queryAll)
</script>

<template>
  <h1>字典管理</h1>

  <div class="container">
    <el-button type="primary" @click="addDict">+ 新增字典项</el-button>
  </div>

  <div class="container">
    <el-table :data="dictList" border v-loading="loading">
      <el-table-column prop="id" label="ID" width="60" align="center" />
      <el-table-column prop="dictCode" label="字典编码" width="160" align="center" />
      <el-table-column prop="label" label="显示名称" min-width="200" align="center" />
      <el-table-column prop="score" label="分值" width="80" align="center" />
      <el-table-column prop="sort" label="排序" width="80" align="center" />
      <el-table-column prop="status" label="状态" width="80" align="center">
        <template #default="scope">{{ scope.row.status === 1 ? '启用' : '禁用' }}</template>
      </el-table-column>
      <el-table-column label="操作" width="200" align="center">
        <template #default="scope">
          <el-button type="primary" size="small" @click="editDict(scope.row)">编辑</el-button>
          <el-button type="danger" size="small" @click="deleteDict(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
  </div>

  <el-dialog v-model="dialogVisible" :title="dialogTitle" width="500">
    <el-form ref="dictFormRef" :model="dictForm" :rules="rules" label-width="100px">
      <el-form-item label="字典编码" prop="dictCode">
        <el-input v-model="dictForm.dictCode" placeholder="例如：violation_reason" />
      </el-form-item>
      <el-form-item label="显示名称" prop="label">
        <el-input v-model="dictForm.label" placeholder="例如：迟到/早退 1 次" />
      </el-form-item>
      <el-form-item label="分值" prop="score">
        <el-input-number v-model="dictForm.score" :min="1" :max="100" />
      </el-form-item>
      <el-form-item label="排序">
        <el-input-number v-model="dictForm.sort" :min="0" :max="999" />
      </el-form-item>
    </el-form>

    <template #footer>
      <el-button @click="dialogVisible = false">取消</el-button>
      <el-button type="primary" @click="saveDict">保存</el-button>
    </template>
  </el-dialog>
</template>

<style scoped>
.container {
  margin: 12px 0;
}
</style>
