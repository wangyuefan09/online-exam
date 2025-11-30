<template>
  <div class="home">
    <el-row :gutter="20">
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-content">
            <el-icon class="stat-icon" color="#409EFF"><Document /></el-icon>
            <div>
              <div class="stat-value">128</div>
              <div class="stat-label">题目总数</div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-content">
            <el-icon class="stat-icon" color="#67C23A"><Tickets /></el-icon>
            <div>
              <div class="stat-value">25</div>
              <div class="stat-label">试卷总数</div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-content">
            <el-icon class="stat-icon" color="#E6A23C"><Edit /></el-icon>
            <div>
              <div class="stat-value">12</div>
              <div class="stat-label">进行中考试</div>
            </div>
          </div>
        </el-card>
      </el-col>
      <el-col :span="6">
        <el-card class="stat-card">
          <div class="stat-content">
            <el-icon class="stat-icon" color="#F56C6C"><User /></el-icon>
            <div>
              <div class="stat-value">356</div>
              <div class="stat-label">学生总数</div>
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <el-card style="margin-top: 20px">
      <template #header>
        <span>系统公告</span>
      </template>
      <el-timeline v-if="newsList.length > 0">
        <el-timeline-item
          v-for="item in newsList"
          :key="item.id"
          :timestamp="item.createdAt"
          placement="top"
        >
          <el-card>
            <h4>{{ item.title }}</h4>
            <p style="margin-top: 10px; color: #666;">{{ item.introduction || item.content }}</p>
          </el-card>
        </el-timeline-item>
      </el-timeline>
      <el-empty v-else description="暂无公告" />
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { getNewsList } from '@/api/news'

const newsList = ref([])

const loadNews = async () => {
  try {
    const res = await getNewsList({ current: 1, size: 5 })
    newsList.value = res.data.records
  } catch (error) {
    console.error('加载公告失败', error)
  }
}

onMounted(() => {
  loadNews()
})
</script>

<style scoped>
.home {
  padding: 20px;
}

.stat-card {
  cursor: pointer;
  transition: all 0.3s;
  border-radius: 8px;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 4px 12px rgba(93, 173, 226, 0.3);
}

.stat-content {
  display: flex;
  align-items: center;
  gap: 20px;
}

.stat-icon {
  font-size: 48px;
}

.stat-value {
  font-size: 28px;
  font-weight: bold;
  color: #2c3e50;
}

.stat-label {
  font-size: 14px;
  color: #7f8c8d;
  margin-top: 5px;
}

:deep(.el-card) {
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

:deep(.el-card__header) {
  background: linear-gradient(90deg, #5dade2 0%, #85c1e9 100%);
  color: #fff;
  font-weight: 600;
}

:deep(.el-timeline-item__timestamp) {
  color: #5dade2;
}
</style>
