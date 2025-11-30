<template>
  <div class="student-score-combined">
    <el-card>
      <template #header>
        <span>学生成绩1+成绩2管理</span>
      </template>

      <el-table :data="tableData" border stripe>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="studentId" label="学号" width="120" />
        <el-table-column prop="studentName" label="姓名" width="100" />
        <el-table-column prop="class" label="班级" width="120" />
        <el-table-column prop="score1" label="成绩1" width="100">
          <template #default="{ row }">
            <span :style="{ color: row.score1 >= 60 ? '#67C23A' : '#F56C6C' }">
              {{ row.score1 || '-' }}
            </span>
          </template>
        </el-table-column>
        <el-table-column prop="score2" label="成绩2" width="100">
          <template #default="{ row }">
            <span :style="{ color: row.score2 >= 60 ? '#67C23A' : '#F56C6C' }">
              {{ row.score2 || '-' }}
            </span>
          </template>
        </el-table-column>
        <el-table-column prop="totalScore" label="总分" width="100">
          <template #default="{ row }">
            <span style="font-weight: bold; color: #5dade2;">
              {{ (row.score1 || 0) + (row.score2 || 0) }}
            </span>
          </template>
        </el-table-column>
        <el-table-column prop="average" label="平均分" width="100">
          <template #default="{ row }">
            {{ ((row.score1 || 0) + (row.score2 || 0)) / 2 }}
          </template>
        </el-table-column>
        <el-table-column label="操作" width="150" fixed="right">
          <template #default="{ row }">
            <el-button size="small" type="primary" @click="handleView(row)">查看详情</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { ElMessage } from 'element-plus'

const tableData = ref([])

const handleView = (row) => {
  ElMessage.info('查看详情功能开发中')
}
</script>

<style scoped>
:deep(.el-card) {
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
}

:deep(.el-card__header) {
  background: linear-gradient(90deg, #5dade2 0%, #85c1e9 100%);
  color: #fff;
  font-weight: 600;
}

:deep(.el-table th) {
  background: #ebf5fb !important;
  color: #2c3e50;
  font-weight: 600;
}

:deep(.el-button--primary) {
  background: #5dade2;
  border-color: #5dade2;
}

:deep(.el-button--primary:hover) {
  background: #3498db;
  border-color: #3498db;
}
</style>
