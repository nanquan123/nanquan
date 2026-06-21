<script setup>
import { nextTick, onBeforeUnmount, onMounted, ref } from 'vue'
import * as echarts from 'echarts'
import { queryEmpGenderDataApi, queryEmpJobDataApi } from '@/api/report'

const loading = ref(true)
const barRef = ref()
const pieRef = ref()
let barChart = null
let pieChart = null

const loadData = async () => {
  loading.value = true
  try {
    const [jobRes, genderRes] = await Promise.all([queryEmpJobDataApi(), queryEmpGenderDataApi()])
    const jobs = jobRes?.data?.jobList || []
    const jobCounts = jobRes?.data?.dataList || []
    const genders = Array.isArray(genderRes?.data) ? genderRes.data : []
    await nextTick()
    renderBar(jobs, jobCounts)
    renderPie(genders)
  } finally {
    loading.value = false
  }
}

const renderBar = (jobs, counts) => {
  if (!barRef.value) return
  if (!barChart) barChart = echarts.init(barRef.value)
  barChart.setOption({
    title: { text: '员工职位统计', left: 'center', top: 12, textStyle: { fontSize: 28, fontWeight: 700, color: '#222' } },
    tooltip: { trigger: 'axis' },
    xAxis: {
      type: 'category',
      data: jobs,
      axisLine: { lineStyle: { color: '#999' } },
      axisTick: { show: false },
      axisLabel: { color: '#666', fontSize: 13 }
    },
    yAxis: {
      type: 'value',
      splitLine: { lineStyle: { color: '#e8e8e8' } },
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: { color: '#777', fontSize: 13 }
    },
    grid: { left: 55, right: 30, bottom: 55, top: 90 },
    series: [
      {
        type: 'bar',
        data: counts,
        barWidth: 42,
        itemStyle: {
          borderRadius: [3, 3, 0, 0],
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: '#f4c978' },
            { offset: 1, color: '#d84f8c' }
          ])
        }
      }
    ]
  })
}

const renderPie = (rows) => {
  if (!pieRef.value) return
  if (!pieChart) pieChart = echarts.init(pieRef.value)
  pieChart.setOption({
    title: { text: '员工性别统计', left: 'center', top: 12, textStyle: { fontSize: 28, fontWeight: 700, color: '#222' } },
    tooltip: { trigger: 'item' },
    legend: { top: 58, left: 'center', itemWidth: 14, itemHeight: 8, textStyle: { color: '#555', fontSize: 13 } },
    color: ['#5470c6', '#9bd37d'],
    series: [
      {
        type: 'pie',
        radius: ['52%', '72%'],
        center: ['50%', '60%'],
        data: rows.map((item) => ({
          name: item.name || item.gender || '-',
          value: item.value || item.count || 0
        })),
        label: { show: false },
        labelLine: { show: false }
      }
    ]
  })
}

const handleResize = () => {
  if (barChart) barChart.resize()
  if (pieChart) pieChart.resize()
}

onMounted(() => {
  loadData()
  window.addEventListener('resize', handleResize)
})

onBeforeUnmount(() => {
  window.removeEventListener('resize', handleResize)
  if (barChart) barChart.dispose()
  if (pieChart) pieChart.dispose()
  barChart = null
  pieChart = null
})
</script>

<template>
  <el-row :gutter="16" class="report-wrap" v-loading="loading">
    <el-col :span="12"><div ref="barRef" class="chart-box chart-box-left"></div></el-col>
    <el-col :span="12"><div ref="pieRef" class="chart-box"></div></el-col>
  </el-row>
</template>

<style scoped>
.report-wrap {
  margin-top: 4px;
}
.chart-box {
  height: 620px;
  background: #f8f8f8;
}
.chart-box-left {
  border-right: 1px solid #e5e5e5;
}
</style>