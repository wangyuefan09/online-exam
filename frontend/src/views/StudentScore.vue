<template>
  <div class="student-score">
    <el-card>
      <template #header>
        <span>学生成绩管理</span>
      </template>

      <el-form :inline="true" :model="queryParams">
        <el-form-item label="学号">
          <el-input v-model="queryParams.studentId" placeholder="请输入学号" clearable />
        </el-form-item>
        <el-form-item label="姓名">
          <el-input v-model="queryParams.name" placeholder="请输入姓名" clearable />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleQuery">查询</el-button>
          <el-button @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="tableData" border stripe>
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="studentId" label="学号" width="120" />
        <el-table-column prop="studentName" label="姓名" width="100" />
        <el-table-column prop="class" label="班级" width="120" />
        <el-table-column prop="subject" label="科目" show-overflow-tooltip />
        <el-table-column prop="score" label="成绩" width="100">
          <template #default="{ row }">
            <span :style="{ color: row.score >= 60 ? '#67C23A' : '#F56C6C', fontWeight: 'bold' }">
              {{ row.score || '-' }}
            </span>
          </template>
        </el-table-column>
        <el-table-column prop="rank" label="排名" width="80" />
        <el-table-column prop="examTime" label="考试时间" width="160" />
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="{ row }">
            <el-button size="small" type="primary" @click="handleView(row)">查看</el-button>
            <el-button size="small" type="success" @click="handleEdit(row)">修改</el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { ElMessage } from 'element-plus'

const tableData = ref([])

const queryParams = reactive({
  studentId: '',
  name: ''
})

const handleQuery = () => {
  ElMessage.info('查询功能开发中')
}

const resetQuery = () => {
  queryParams.studentId = ''
  queryParams.name = ''
}

const handleView = (row) => {
  ElMessage.info('查看功能开发中')
}

const handleEdit = (row) => {
  ElMessage.info('修改功能开发中')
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
