<script setup>
import { nextTick, onBeforeUnmount, onMounted, ref } from 'vue'
import * as echarts from 'echarts'
import { queryStuCountDataApi, queryStuDegreeDataApi } from '@/api/report'

const loading = ref(true)
const barRef = ref()
const pieRef = ref()
let barChart = null
let pieChart = null

const loadData = async () => {
  loading.value = true
  try {
    const [degreeRes, countRes] = await Promise.all([queryStuDegreeDataApi(), queryStuCountDataApi()])
    const degrees = Array.isArray(degreeRes?.data) ? degreeRes.data : []
    const clazzList = countRes?.data?.clazzList || []
    const dataList = countRes?.data?.dataList || []
    await nextTick()
    renderBar(clazzList, dataList)
    renderPie(degrees)
  } finally {
    loading.value = false
  }
}

const renderBar = (clazzList, dataList) => {
  if (!barRef.value) return
  if (!barChart) barChart = echarts.init(barRef.value)
  barChart.setOption({
    title: { text: '班级人数统计', left: 'center', top: 12, textStyle: { fontSize: 28, fontWeight: 700, color: '#222' } },
    tooltip: { trigger: 'axis' },
    xAxis: {
      type: 'category',
      data: clazzList,
      axisLine: { lineStyle: { color: '#999' } },
      axisTick: { show: false },
      // ✅ 这里修改：竖排展示
      axisLabel: {
        interval: 0,
        rotate: 90, // 旋转90度竖排
        color: '#666',
        fontSize: 13,
        margin: 15
      }
    },
    yAxis: {
      type: 'value',
      splitLine: { lineStyle: { color: '#e8e8e8' } },
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: { color: '#777', fontSize: 13 }
    },
    grid: {
      left: 55,
      right: 30,
      bottom: 120, // ✅ 加大底部距离，防止文字被截断
      top: 90
    },
    series: [
      {
        type: 'bar',
        data: dataList,
        barWidth: 40,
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
    title: { text: '学员学历统计', left: 'center', top: 12, textStyle: { fontSize: 28, fontWeight: 700, color: '#222' } },
    tooltip: { trigger: 'item' },
    legend: { top: 58, left: 'center', itemWidth: 14, itemHeight: 8, textStyle: { color: '#555', fontSize: 13 } },
    color: ['#5470c6', '#91cc75', '#fac858', '#ee6666', '#73c0de', '#3ba272', '#fc8452'],
    series: [
      {
        type: 'pie',
        radius: ['52%', '72%'],
        center: ['50%', '60%'],
        data: rows.map((item) => ({
          name: item.name || item.degree || '-',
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