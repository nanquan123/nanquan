<script setup>
import { computed, onMounted, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useRouter } from 'vue-router'
import { getLoginUser, hasAnyPermission } from '@/utils/auth'

const loginName = ref('')
const router = useRouter()

const menus = [
  { title: '首页', path: '/index', icon: 'Promotion' },
  {
    title: '教学管理',
    icon: 'Reading',
    children: [
      { title: '课程管理', path: '/course', icon: 'Notebook', permissions: ['course:view'] },
      { title: '考勤管理', path: '/attendance', icon: 'Finished', permissions: ['attendance:view'] },
      { title: '请假审批', path: '/leave', icon: 'Edit', permissions: ['leave:view'] }
    ]
  },
  {
    title: '班级学员管理',
    icon: 'Menu',
    children: [
      { title: '班级管理', path: '/clazz', icon: 'HomeFilled', permissions: ['clazz:view'] },
      { title: '学员管理', path: '/stu', icon: 'UserFilled', permissions: ['student:view'] }
    ]
  },
  {
    title: '系统管理',
    icon: 'Tools',
    children: [
      { title: '部门管理', path: '/dept', icon: 'HelpFilled', permissions: ['dept:view'] },
      { title: '员工管理', path: '/emp', icon: 'Avatar', permissions: ['emp:view'] },
      { title: '角色权限', path: '/rbac', icon: 'Lock', permissions: ['rbac:view'] },
      { title: '字典管理', path: '/dict', icon: 'Setting', permissions: ['dict:view'] }
    ]
  },
  {
    title: '数据统计',
    icon: 'Histogram',
    children: [
      { title: '员工统计', path: '/empReport', icon: 'InfoFilled', permissions: ['report:emp'] },
      { title: '学员统计', path: '/stuReport', icon: 'Share', permissions: ['report:student'] },
      { title: '考勤统计', path: '/attendanceReport', icon: 'DataAnalysis', permissions: ['report:attendance'] },
      { title: '操作日志', path: '/log', icon: 'Document', permissions: ['log:view'] }
    ]
  }
]

const visibleMenus = computed(() =>
  menus
    .map((menu) => {
      if (!menu.children) {
        return hasAnyPermission(menu.permissions) ? menu : null
      }
      const children = menu.children.filter((item) => hasAnyPermission(item.permissions))
      return children.length ? { ...menu, children } : null
    })
    .filter(Boolean)
)

onMounted(() => {
  const loginUser = getLoginUser()
  loginName.value = loginUser?.name || ''
})

const logout = () => {
  ElMessageBox.confirm('确认退出登录吗？', '提示', {
    confirmButtonText: '确认',
    cancelButtonText: '取消',
    type: 'warning'
  })
    .then(() => {
      ElMessage.success('退出成功')
      localStorage.removeItem('loginUser')
      router.push('/login')
    })
    .catch(() => ElMessage.info('已取消退出'))
}
</script>

<template>
  <div class="common-layout">
    <el-container>
      <el-header class="header">
        <span class="title">TLias 教学管理系统</span>
        <span class="right-tool">
          <a href="javascript:;" @click="logout">
            <el-icon><SwitchButton /></el-icon>
            退出登录（{{ loginName }}）
          </a>
        </span>
      </el-header>

      <el-container>
        <el-aside width="220px" class="aside">
          <el-menu router>
            <template v-for="menu in visibleMenus" :key="menu.title">
              <el-menu-item v-if="!menu.children" :index="menu.path">
                <el-icon><component :is="menu.icon" /></el-icon>
                {{ menu.title }}
              </el-menu-item>
              <el-sub-menu v-else :index="menu.title">
                <template #title>
                  <el-icon><component :is="menu.icon" /></el-icon>
                  {{ menu.title }}
                </template>
                <el-menu-item v-for="child in menu.children" :key="child.path" :index="child.path">
                  <el-icon><component :is="child.icon" /></el-icon>
                  {{ child.title }}
                </el-menu-item>
              </el-sub-menu>
            </template>
          </el-menu>
        </el-aside>

        <el-main>
          <router-view />
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<style scoped>
.header {
  background: #1f6f8b;
}

.title {
  color: #fff;
  font-size: 28px;
  font-family: "Microsoft YaHei", sans-serif;
  line-height: 60px;
  font-weight: 700;
}

.right-tool {
  float: right;
  line-height: 60px;
}

a {
  color: #fff;
  text-decoration: none;
}

.aside {
  border-right: 1px solid #dcdfe6;
  min-height: calc(100vh - 60px);
}
</style>
