<template>
  <div class="record">
    <el-card>
      <template #header>
        <span>成绩查询</span>
      </template>

      <el-form :inline="true" :model="queryParams">
        <el-form-item label="学号">
          <el-input v-model="queryParams.studentId" placeholder="请输入学号" clearable />
        </el-form-item>
        <el-form-item label="科目">
          <el-input v-model="queryParams.subject" placeholder="请输入科目" clearable />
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
        <el-table-column prop="studentClass" label="班级" width="120" />
        <el-table-column prop="subject" label="科目" show-overflow-tooltip />
        <el-table-column prop="paper" label="试卷" show-overflow-tooltip />
        <el-table-column prop="score" label="得分" width="100">
          <template #default="{ row }">
            <span :style="{ color: row.score >= 60 ? '#67C23A' : '#F56C6C' }">
              {{ row.score || '-' }}
            </span>
          </template>
        </el-table-column>
        <el-table-column prop="createdAt" label="考试时间" width="160" />
        <el-table-column label="操作" width="120" fixed="right">
          <template #default="{ row }">
            <el-button size="small" type="primary" @click="handleView(row)">
              查看详情
            </el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="queryParams.current"
        v-model:page-size="queryParams.size"
        :total="total"
        layout="total, prev, pager, next"
        @current-change="handleQuery"
        style="margin-top: 20px; justify-content: center"
      />
    </el-card>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { getScorePage } from '@/api/score'
import { ElMessage } from 'element-plus'

const tableData = ref([])
const total = ref(0)

const queryParams = reactive({
  current: 1,
  size: 10,
  studentId: '',
  subject: ''
})

const loadData = async () => {
  try {
    const res = await getScorePage(queryParams)
    tableData.value = res.data.records
    total.value = res.data.total
  } catch (error) {
    console.error('加载数据失败', error)
  }
}

const handleQuery = () => {
  loadData()
}

const resetQuery = () => {
  queryParams.studentId = ''
  queryParams.subject = ''
  queryParams.current = 1
  loadData()
}

const handleView = (row) => {
  ElMessage.info('查看详情功能开发中')
}

onMounted(() => {
  loadData()
})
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
