<template>
  <el-container class="layout-container">
    <el-aside width="200px">
      <div class="logo">在线考试系统</div>
      <el-menu :default-active="activeMenu" router>
        <el-menu-item index="/home">
          <el-icon><HomeFilled /></el-icon>
          <span>首页</span>
        </el-menu-item>
        
        <el-menu-item index="/profile">
          <el-icon><User /></el-icon>
          <span>个人中心</span>
        </el-menu-item>
        
        <el-menu-item index="/user">
          <el-icon><UserFilled /></el-icon>
          <span>用户管理</span>
        </el-menu-item>
        
        <el-menu-item index="/question">
          <el-icon><Reading /></el-icon>
          <span>题库管理</span>
        </el-menu-item>
        
        <el-menu-item index="/exam-list">
          <el-icon><List /></el-icon>
          <span>考试列表管理</span>
        </el-menu-item>
        
        <el-menu-item index="/exam-score">
          <el-icon><TrendCharts /></el-icon>
          <span>考试成绩管理</span>
        </el-menu-item>
        
        <el-menu-item index="/exam-record">
          <el-icon><Notebook /></el-icon>
          <span>考试记录管理</span>
        </el-menu-item>
        
        <el-menu-item index="/paper">
          <el-icon><Tickets /></el-icon>
          <span>试卷管理</span>
        </el-menu-item>
        
        <el-menu-item index="/student-score-combined">
          <el-icon><DataLine /></el-icon>
          <span>学生成绩综合管理</span>
        </el-menu-item>
        
        <el-menu-item index="/student-score">
          <el-icon><DataAnalysis /></el-icon>
          <span>学生成绩管理</span>
        </el-menu-item>
        
        <el-menu-item index="/record">
          <el-icon><Medal /></el-icon>
          <span>成绩管理</span>
        </el-menu-item>
        
        <el-menu-item index="/news">
          <el-icon><Bell /></el-icon>
          <span>资讯管理</span>
        </el-menu-item>
        
        <el-menu-item index="/statistics">
          <el-icon><PieChart /></el-icon>
          <span>考试统计</span>
        </el-menu-item>
      </el-menu>
    </el-aside>
    
    <el-container>
      <el-header>
        <div class="header-right">
          <span>{{ userStore.userInfo.name || userStore.userInfo.userName || '用户' }}</span>
          <el-button type="danger" size="small" @click="handleLogout">退出</el-button>
        </div>
      </el-header>
      
      <el-main>
        <router-view />
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useUserStore } from '@/store/user'
import { ElMessageBox } from 'element-plus'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const activeMenu = computed(() => route.path)
const isAdmin = computed(() => userStore.userInfo.role === '管理员' || userStore.userInfo.role === '教师')

const handleLogout = () => {
  ElMessageBox.confirm('确定要退出登录吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(() => {
    userStore.logout()
    router.push('/login')
  })
}
</script>

<style scoped>
.layout-container {
  height: 100vh;
}

.el-aside {
  background: linear-gradient(180deg, #5dade2 0%, #3498db 100%);
  color: #fff;
}

.logo {
  height: 60px;
  line-height: 60px;
  text-align: center;
  font-size: 20px;
  font-weight: bold;
  background: rgba(255, 255, 255, 0.1);
  letter-spacing: 2px;
}

.el-menu {
  border: none;
  background: transparent;
}

:deep(.el-menu-item) {
  color: #fff !important;
  background: transparent !important;
}

:deep(.el-menu-item:hover) {
  background: rgba(255, 255, 255, 0.15) !important;
}

:deep(.el-menu-item.is-active) {
  background: rgba(255, 255, 255, 0.2) !important;
  border-left: 4px solid #fff;
}

.el-header {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  background: linear-gradient(90deg, #5dade2 0%, #85c1e9 100%);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  color: #fff;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 15px;
}

.header-right span {
  color: #fff;
  font-weight: 500;
}

.el-main {
  background: #f5f7fa;
  padding: 20px;
}
</style>
