<script setup>
import { onMounted, ref, watch } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { queryPageApi, addApi, queryInfoApi, updateApi, deleteApi } from '@/api/clazz'
import { queryTeachersApi } from '@/api/emp'

const subjects = ref([
  { name: 'Java', value: 1 },
  { name: '前端', value: 2 },
  { name: '大数据', value: 3 },
  { name: 'Python', value: 4 },
  { name: 'Go', value: 5 }
])

const empList = ref([])
const queryAllEmp = async () => {
  const result = await queryTeachersApi()
  if (result.code) {
    empList.value = result.data
  }
}

const searchClazz = ref({ name: '', date: [], begin: '', end: '' })
watch(
  () => searchClazz.value.date,
  (val) => {
    if (val && val.length === 2) {
      searchClazz.value.begin = val[0]
      searchClazz.value.end = val[1]
      return
    }
    searchClazz.value.begin = ''
    searchClazz.value.end = ''
  }
)

const clazzList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const background = ref(true)

const search = async () => {
  const result = await queryPageApi(
    searchClazz.value.name,
    searchClazz.value.begin,
    searchClazz.value.end,
    currentPage.value,
    pageSize.value
  )
  if (result.code) {
    clazzList.value = result.data.rows
    total.value = result.data.total
  }
}

const clear = () => {
  searchClazz.value = { name: '', date: [], begin: '', end: '' }
  currentPage.value = 1
  search()
}

const handleSizeChange = () => search()
const handleCurrentChange = () => search()

const dialogVisible = ref(false)
const dialogTitle = ref('新增班级')
const clazzFormRef = ref()
const clazz = ref({
  name: '',
  room: '',
  beginDate: '',
  endDate: '',
  masterId: '',
  subject: ''
})

const rules = ref({
  name: [
    { required: true, message: '请输入班级名称', trigger: 'blur' },
    { min: 2, max: 20, message: '班级名称长度应在2-20之间', trigger: 'blur' }
  ],
  room: [{ required: true, message: '请输入教室', trigger: 'blur' }],
  beginDate: [{ required: true, message: '请选择开课日期', trigger: 'change' }],
  endDate: [{ required: true, message: '请选择结课日期', trigger: 'change' }],
  masterId: [{ required: true, message: '请选择班主任', trigger: 'change' }],
  subject: [{ required: true, message: '请选择学科', trigger: 'change' }]
})

const addClazz = () => {
  dialogVisible.value = true
  dialogTitle.value = '新增班级'
  clazz.value = { name: '', room: '', beginDate: '', endDate: '', masterId: '', subject: '' }
  if (clazzFormRef.value) clazzFormRef.value.resetFields()
}

const edit = async (id) => {
  const result = await queryInfoApi(id)
  if (result.code) {
    dialogVisible.value = true
    dialogTitle.value = '修改班级'
    clazz.value = result.data
  }
}

const save = async () => {
  if (!clazzFormRef.value) return
  clazzFormRef.value.validate(async (valid) => {
    if (!valid) {
      ElMessage.error('表单校验不通过')
      return
    }

    let result
    if (clazz.value.id) {
      result = await updateApi(clazz.value)
    } else {
      result = await addApi(clazz.value)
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
  ElMessageBox.confirm('您确认删除该班级吗?', '提示', {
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

onMounted(() => {
  search()
  queryAllEmp()
})
</script>

<template>
  <h1>班级管理</h1>

  <div class="container">
    <el-form :inline="true" :model="searchClazz">
      <el-form-item label="班级名称">
        <el-input v-model="searchClazz.name" placeholder="请输入班级名称" />
      </el-form-item>
      <el-form-item label="开课时间">
        <el-date-picker
          v-model="searchClazz.date"
          type="daterange"
          range-separator="到"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          value-format="YYYY-MM-DD"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="search">查询</el-button>
        <el-button @click="clear">清空</el-button>
      </el-form-item>
    </el-form>
  </div>

  <div class="container">
    <el-button v-permission="'clazz:create'" type="primary" @click="addClazz">+ 新增班级</el-button>
  </div>

  <div class="container">
    <el-table :data="clazzList" border style="width: 100%">
      <el-table-column type="index" label="序号" width="80" align="center" />
      <el-table-column prop="name" label="班级名称" min-width="160" align="center" />
      <el-table-column prop="room" label="教室" min-width="120" align="center" />
      <el-table-column prop="masterName" label="班主任" min-width="120" align="center" />
      <el-table-column prop="updateTime" label="最后操作时间" min-width="180" align="center" />
      <el-table-column label="操作" width="180" align="center">
        <template #default="scope">
          <el-button v-permission="'clazz:update'" type="primary" size="small" @click="edit(scope.row.id)">
            <el-icon><EditPen /></el-icon>
            编辑
          </el-button>
          <el-button v-permission="'clazz:delete'" type="danger" size="small" @click="deleteById(scope.row.id)">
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
      :background="background"
      :page-sizes="[5, 10, 20, 30]"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
    />
  </div>

  <el-dialog v-model="dialogVisible" :title="dialogTitle" width="620">
    <el-form ref="clazzFormRef" :model="clazz" :rules="rules" label-width="90px">
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="班级名称" prop="name">
            <el-input v-model="clazz.name" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="教室" prop="room">
            <el-input v-model="clazz.room" />
          </el-form-item>
        </el-col>
      </el-row>

      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="开课日期" prop="beginDate">
            <el-date-picker v-model="clazz.beginDate" type="date" style="width: 100%" value-format="YYYY-MM-DD" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="结课日期" prop="endDate">
            <el-date-picker v-model="clazz.endDate" type="date" style="width: 100%" value-format="YYYY-MM-DD" />
          </el-form-item>
        </el-col>
      </el-row>

      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="班主任" prop="masterId">
            <el-select v-model="clazz.masterId" placeholder="请选择班主任" style="width: 100%">
              <el-option v-for="e in empList" :key="e.id" :label="e.name" :value="e.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="学科" prop="subject">
            <el-select v-model="clazz.subject" placeholder="请选择学科" style="width: 100%">
              <el-option v-for="s in subjects" :key="s.value" :label="s.name" :value="s.value" />
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>

    <template #footer>
      <el-button @click="dialogVisible = false">取消</el-button>
      <el-button type="primary" @click="save">保存</el-button>
    </template>
  </el-dialog>
</template>

<style scoped>
.container {
  margin: 12px 0;
}
</style>
