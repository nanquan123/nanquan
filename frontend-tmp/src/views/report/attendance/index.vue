<script setup>
import { nextTick, onBeforeUnmount, onMounted, ref, computed } from 'vue'
import * as echarts from 'echarts'
import { getAttendanceRateStatsAPI } from '@/api/attendance'
import { queryAllApi } from '@/api/clazz'
import { getAllCourseNamesAPI } from '@/api/course'

const loading = ref(true)
const statsData = ref([])
const barRef = ref()
const pieRef = ref()
const lineRef = ref()
let barChart = null
let pieChart = null
let lineChart = null

// 班级列表（从后端动态获取）
const clazzList = ref([])
const clazzFilter = ref('')
// 课程名称列表（从后端动态获取）
const courseNameList = ref([])
const courseFilter = ref('')

// 组合筛选：班级 + 课程名称
const filteredData = computed(() => {
  let data = statsData.value
  if (clazzFilter.value) {
    data = data.filter(item => item.clazzName === clazzFilter.value)
  }
  if (courseFilter.value) {
    data = data.filter(item => item.courseName === courseFilter.value)
  }
  return data
})

const loadData = async () => {
  loading.value = true
  try {
    const res = await getAttendanceRateStatsAPI()
    if (res.code) {
      statsData.value = res.data || []
    }
    await nextTick()
    renderCharts()
  } finally {
    loading.value = false
  }
}

const renderCharts = () => {
  renderBar()
  renderPie()
  renderLine()
}

// 柱状图：各班级课程考勤率
const renderBar = () => {
  if (!barRef.value || filteredData.value.length === 0) return
  if (!barChart) barChart = echarts.init(barRef.value)

  const data = filteredData.value
  const xLabels = data.map(item =>
    (item.clazzName || '未知班级') + ' - ' + (item.courseName || '未知课程')
  )
  const rates = data.map(item => Number(item.attendanceRate) || 0)

  barChart.setOption({
    title: {
      text: '各班级课程考勤率',
      left: 'center',
      top: 12,
      textStyle: { fontSize: 24, fontWeight: 700, color: '#222' }
    },
    tooltip: {
      trigger: 'axis',
      formatter: function (params) {
        const p = params[0]
        const item = data[p.dataIndex]
        return `<strong>${p.name}</strong><br/>
                考勤率：${p.value}%<br/>
                总人数：${item.totalCount}<br/>
                正常：${item.normalCount} | 迟到：${item.lateCount}<br/>
                缺勤：${item.absentCount} | 请假：${item.leaveCount}`
      }
    },
    xAxis: {
      type: 'category',
      data: xLabels,
      axisLine: { lineStyle: { color: '#999' } },
      axisTick: { show: false },
      axisLabel: {
        interval: 0,
        rotate: 45,
        color: '#666',
        fontSize: 11,
        margin: 12
      }
    },
    yAxis: {
      type: 'value',
      min: 0,
      max: 100,
      splitLine: { lineStyle: { color: '#e8e8e8' } },
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: {
        color: '#777',
        fontSize: 13,
        formatter: '{value}%'
      }
    },
    grid: {
      left: 60,
      right: 30,
      bottom: 120,
      top: 90
    },
    series: [
      {
        type: 'bar',
        data: rates.map(rate => ({
          value: rate,
          itemStyle: {
            color: rate >= 80 ? '#67C23A' : rate >= 60 ? '#E6A23C' : '#F56C6C',
            borderRadius: [3, 3, 0, 0]
          }
        })),
        barWidth: 35,
        label: {
          show: true,
          position: 'top',
          formatter: '{c}%',
          color: '#555',
          fontSize: 11
        }
      }
    ]
  })
}

// 饼图：整体考勤状态分布
const renderPie = () => {
  if (!pieRef.value || filteredData.value.length === 0) return
  if (!pieChart) pieChart = echarts.init(pieRef.value)

  const data = filteredData.value
  const totalNormal = data.reduce((s, i) => s + (Number(i.normalCount) || 0), 0)
  const totalLate = data.reduce((s, i) => s + (Number(i.lateCount) || 0), 0)
  const totalEarly = data.reduce((s, i) => s + (Number(i.earlyCount) || 0), 0)
  const totalAbsent = data.reduce((s, i) => s + (Number(i.absentCount) || 0), 0)
  const totalLeave = data.reduce((s, i) => s + (Number(i.leaveCount) || 0), 0)

  pieChart.setOption({
    title: {
      text: '考勤状态分布',
      left: 'center',
      top: 12,
      textStyle: { fontSize: 24, fontWeight: 700, color: '#222' }
    },
    tooltip: {
      trigger: 'item',
      formatter: '{b}：{c}人 ({d}%)'
    },
    legend: {
      top: 58,
      left: 'center',
      itemWidth: 14,
      itemHeight: 8,
      textStyle: { color: '#555', fontSize: 13 }
    },
    color: ['#67C23A', '#E6A23C', '#F56C6C', '#909399', '#409EFF'],
    series: [
      {
        type: 'pie',
        radius: ['48%', '68%'],
        center: ['50%', '60%'],
        data: [
          { name: '正常', value: totalNormal },
          { name: '迟到', value: totalLate },
          { name: '早退', value: totalEarly },
          { name: '缺勤', value: totalAbsent },
          { name: '请假', value: totalLeave }
        ].filter(d => d.value > 0),
        label: { show: false },
        labelLine: { show: false },
        emphasis: {
          label: {
            show: true,
            fontSize: 16,
            fontWeight: 'bold'
          }
        }
      }
    ]
  })
}

// 折线图：各课程考勤率趋势
const renderLine = () => {
  if (!lineRef.value || filteredData.value.length === 0) return
  if (!lineChart) lineChart = echarts.init(lineRef.value)

  const data = filteredData.value
  const xLabels = data.map(item =>
    (item.clazzName || '未知班级') + ' - ' + (item.courseName || '未知课程')
  )
  const rates = data.map(item => Number(item.attendanceRate) || 0)

  lineChart.setOption({
    title: {
      text: '考勤率趋势',
      left: 'center',
      top: 12,
      textStyle: { fontSize: 24, fontWeight: 700, color: '#222' }
    },
    tooltip: {
      trigger: 'axis',
      formatter: function (params) {
        const p = params[0]
        const item = data[p.dataIndex]
        return `<strong>${p.name}</strong><br/>考勤率：${p.value}%<br/>日期：${item.courseDate || '-'}`
      }
    },
    xAxis: {
      type: 'category',
      data: xLabels,
      axisLine: { lineStyle: { color: '#999' } },
      axisTick: { show: false },
      axisLabel: {
        interval: 0,
        rotate: 45,
        color: '#666',
        fontSize: 11,
        margin: 12
      }
    },
    yAxis: {
      type: 'value',
      min: 0,
      max: 100,
      splitLine: { lineStyle: { color: '#e8e8e8' } },
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: {
        color: '#777',
        fontSize: 13,
        formatter: '{value}%'
      }
    },
    grid: {
      left: 60,
      right: 30,
      bottom: 120,
      top: 90
    },
    series: [
      {
        type: 'line',
        data: rates,
        smooth: true,
        lineStyle: { width: 3, color: '#409EFF' },
        itemStyle: { color: '#409EFF' },
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: 'rgba(64,158,255,0.3)' },
            { offset: 1, color: 'rgba(64,158,255,0.05)' }
          ])
        },
        markLine: {
          silent: true,
          data: [
            { yAxis: 80, label: { formatter: '良好线 80%', color: '#67C23A' }, lineStyle: { color: '#67C23A', type: 'dashed' } },
            { yAxis: 60, label: { formatter: '警戒线 60%', color: '#E6A23C' }, lineStyle: { color: '#E6A23C', type: 'dashed' } }
          ]
        }
      }
    ]
  })
}

const handleResize = () => {
  if (barChart) barChart.resize()
  if (pieChart) pieChart.resize()
  if (lineChart) lineChart.resize()
}

onMounted(() => {
  loadData()
  // 动态加载班级列表
  queryAllApi().then(res => {
    if (res.code) {
      clazzList.value = (res.data || []).map(item => item.name).filter(Boolean)
    }
  })
  // 动态加载课程名称列表
  getAllCourseNamesAPI().then(res => {
    if (res.code) {
      courseNameList.value = res.data || []
    }
  })
  window.addEventListener('resize', handleResize)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  if (barChart) barChart.dispose()
  if (pieChart) pieChart.dispose()
  if (lineChart) lineChart.dispose()
  barChart = null
  pieChart = null
  lineChart = null
})
</script>

<template>
  <div>
    <!-- 筛选栏 -->
    <el-card style="margin-bottom: 16px;">
      <el-form :inline="true">
        <el-form-item label="按班级筛选">
          <el-select v-model="clazzFilter" placeholder="全部班级" clearable style="width: 200px" @change="nextTick(() => renderCharts())">
            <el-option v-for="name in clazzList" :key="name" :label="name" :value="name" />
          </el-select>
        </el-form-item>
        <el-form-item label="按课程筛选">
          <el-select v-model="courseFilter" placeholder="全部课程" clearable style="width: 200px" @change="nextTick(() => renderCharts())">
            <el-option v-for="name in courseNameList" :key="name" :label="name" :value="name" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="loadData">刷新数据</el-button>
        </el-form-item>
        <el-form-item label="统计说明" style="margin-left: 20px;">
          <span style="color: #999; font-size: 13px;">
            考勤率 = (正常 + 迟到 + 早退) / 总人数 × 100%
          </span>
        </el-form-item>
      </el-form>
    </el-card>

    <!-- 图表区域 -->
    <div v-loading="loading">
      <el-row :gutter="16" style="margin-bottom: 16px;">
        <el-col :span="14">
          <el-card>
            <div ref="barRef" class="chart-box"></div>
          </el-card>
        </el-col>
        <el-col :span="10">
          <el-card>
            <div ref="pieRef" class="chart-box"></div>
          </el-card>
        </el-col>
      </el-row>
      <el-row :gutter="16">
        <el-col :span="24">
          <el-card>
            <div ref="lineRef" class="chart-box chart-box-line"></div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 数据表格 -->
    <el-card style="margin-top: 16px;">
      <template #header>
        <span>考勤率明细数据</span>
      </template>
      <el-table :data="filteredData" border stripe max-height="400">
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="clazzName" label="班级" width="120" />
        <el-table-column prop="courseName" label="课程" min-width="150" />
        <el-table-column prop="courseDate" label="日期" width="120" />
        <el-table-column prop="totalCount" label="总人数" width="80" align="center" />
        <el-table-column prop="normalCount" label="正常" width="70" align="center">
          <template #default="scope"><el-tag size="small" type="success">{{ scope.row.normalCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="lateCount" label="迟到" width="70" align="center">
          <template #default="scope"><el-tag size="small" type="warning">{{ scope.row.lateCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="earlyCount" label="早退" width="70" align="center">
          <template #default="scope"><el-tag size="small" type="warning">{{ scope.row.earlyCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="absentCount" label="缺勤" width="70" align="center">
          <template #default="scope"><el-tag size="small" type="danger">{{ scope.row.absentCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="leaveCount" label="请假" width="70" align="center">
          <template #default="scope"><el-tag size="small" type="primary">{{ scope.row.leaveCount }}</el-tag></template>
        </el-table-column>
        <el-table-column prop="attendanceRate" label="考勤率" width="100" align="center">
          <template #default="scope">
            <el-tag :type="scope.row.attendanceRate >= 80 ? 'success' : scope.row.attendanceRate >= 60 ? 'warning' : 'danger'">
              {{ scope.row.attendanceRate }}%
            </el-tag>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<style scoped>
.chart-box {
  height: 480px;
}
.chart-box-line {
  height: 400px;
}
</style>
