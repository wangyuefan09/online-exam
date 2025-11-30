<template>
  <div class="exam-list">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>考试列表管理</span>
          <el-button type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>
            新增考试
          </el-button>
        </div>
      </template>

      <el-table :data="tableData" border stripe>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="name" label="考试名称" show-overflow-tooltip />
        <el-table-column prop="paper" label="试卷" show-overflow-tooltip />
        <el-table-column prop="startTime" label="开始时间" width="160" />
        <el-table-column prop="endTime" label="结束时间" width="160" />
        <el-table-column prop="duration" label="时长(分钟)" width="100" />
        <el-table-column prop="status" label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="row.status === '进行中' ? 'success' : row.status === '未开始' ? 'info' : 'danger'">
              {{ row.status }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="{ row }">
            <el-button size="small" type="primary" @click="handleEdit(row)">编辑</el-button>
            <el-button size="small" type="danger" @click="handleDelete(row)">删除</el-button>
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

const handleAdd = () => {
  ElMessage.info('新增考试功能开发中')
}

const handleEdit = (row) => {
  ElMessage.info('编辑考试功能开发中')
}

const handleDelete = (row) => {
  ElMessage.info('删除考试功能开发中')
}
</script>

<style scoped>
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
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
