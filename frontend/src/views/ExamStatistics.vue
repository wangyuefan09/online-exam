<template>
  <div class="exam-statistics">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>考试统计管理</span>
          <el-button type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>
            新增统计
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="queryParams">
        <el-form-item label="科目">
          <el-input v-model="queryParams.subject" placeholder="请输入科目" clearable style="width: 200px" />
        </el-form-item>
        <el-form-item label="试卷">
          <el-input v-model="queryParams.paper" placeholder="请输入试卷名称" clearable style="width: 200px" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleQuery">查询</el-button>
          <el-button @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="tableData" border stripe v-loading="loading">
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="subject" label="科目" width="150" show-overflow-tooltip />
        <el-table-column prop="paper" label="试卷名称" width="200" show-overflow-tooltip />
        <el-table-column prop="question" label="题目" min-width="250" show-overflow-tooltip />
        <el-table-column prop="passRate" label="通过率" width="100" align="center">
          <template #default="{ row }">
            <el-tag :type="getPassRateType(row.passRate)">{{ row.passRate }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="examCount" label="考试人数" width="100" align="center" />
        <el-table-column prop="createdAt" label="创建时间" width="180" />
        <el-table-column label="操作" width="200" fixed="right">
          <template #default="{ row }">
            <el-button size="small" class="btn-success" @click="handleEdit(row)">
              编辑
            </el-button>
            <el-button size="small" class="btn-danger" @click="handleDelete(row)">
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="queryParams.current"
        v-model:page-size="queryParams.size"
        :total="total"
        :page-sizes="[10, 20, 50, 100]"
        layout="total, sizes, prev, pager, next, jumper"
        @size-change="handleQuery"
        @current-change="handleQuery"
        style="margin-top: 20px; justify-content: center"
      />
    </el-card>

    <!-- 新增/编辑对话框 -->
    <el-dialog
      v-model="dialogVisible"
      :title="dialogTitle"
      width="700px"
      @close="resetForm"
    >
      <el-form :model="form" :rules="rules" ref="formRef" label-width="100px">
        <el-form-item label="科目" prop="subject">
          <el-input v-model="form.subject" placeholder="请输入科目名称" />
        </el-form-item>
        <el-form-item label="试卷名称" prop="paper">
          <el-input v-model="form.paper" placeholder="请输入试卷名称" />
        </el-form-item>
        <el-form-item label="题目" prop="question">
          <el-input 
            v-model="form.question" 
            type="textarea" 
            :rows="3" 
            placeholder="请输入题目内容"
          />
        </el-form-item>
        <el-form-item label="通过率" prop="passRate">
          <el-input v-model="form.passRate" placeholder="例如：75%" />
          <span style="color: #999; font-size: 12px;">格式：百分比，如 75%</span>
        </el-form-item>
        <el-form-item label="考试人数" prop="examCount">
          <el-input v-model="form.examCount" placeholder="请输入考试人数" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit" :loading="submitLoading">
          确定
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { getStatisticsPage, saveStatistics, updateStatistics, deleteStatistics } from '@/api/statistics'
import { ElMessage, ElMessageBox } from 'element-plus'

const tableData = ref([])
const total = ref(0)
const loading = ref(false)
const dialogVisible = ref(false)
const dialogTitle = ref('')
const formRef = ref()
const submitLoading = ref(false)

const queryParams = reactive({
  current: 1,
  size: 10,
  subject: '',
  paper: ''
})

const form = reactive({
  id: null,
  subject: '',
  paper: '',
  question: '',
  passRate: '',
  examCount: ''
})

const rules = {
  subject: [{ required: true, message: '请输入科目', trigger: 'blur' }],
  paper: [{ required: true, message: '请输入试卷名称', trigger: 'blur' }],
  question: [{ required: true, message: '请输入题目', trigger: 'blur' }],
  passRate: [{ required: true, message: '请输入通过率', trigger: 'blur' }],
  examCount: [{ required: true, message: '请输入考试人数', trigger: 'blur' }]
}

// 根据通过率返回标签类型
const getPassRateType = (passRate) => {
  const rate = parseInt(passRate)
  if (rate >= 80) return 'success'
  if (rate >= 60) return 'warning'
  return 'danger'
}

const loadData = async () => {
  loading.value = true
  try {
    const res = await getStatisticsPage(queryParams)
    if (res && res.data) {
      tableData.value = res.data.records || []
      total.value = res.data.total || 0
    }
  } catch (error) {
    console.error('加载数据失败:', error)
    ElMessage.error('加载数据失败')
  } finally {
    loading.value = false
  }
}

const handleQuery = () => {
  queryParams.current = 1
  loadData()
}

const resetQuery = () => {
  queryParams.subject = ''
  queryParams.paper = ''
  queryParams.current = 1
  loadData()
}

const handleAdd = () => {
  dialogTitle.value = '新增统计'
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑统计'
  Object.assign(form, { ...row })
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除该统计数据吗？', '删除确认', {
    confirmButtonText: '确定删除',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      await deleteStatistics(row.id)
      ElMessage.success('删除成功')
      if (tableData.value.length === 1 && queryParams.current > 1) {
        queryParams.current--
      }
      loadData()
    } catch (error) {
      console.error('删除失败:', error)
      ElMessage.error('删除失败')
    }
  }).catch(() => {})
}

const handleSubmit = async () => {
  try {
    await formRef.value.validate()
    submitLoading.value = true
    
    if (form.id) {
      await updateStatistics(form)
      ElMessage.success('修改成功')
    } else {
      await saveStatistics(form)
      ElMessage.success('新增成功')
    }
    
    dialogVisible.value = false
    loadData()
  } catch (error) {
    if (error !== false) {
      console.error('提交失败:', error)
      ElMessage.error('操作失败，请重试')
    }
  } finally {
    submitLoading.value = false
  }
}

const resetForm = () => {
  formRef.value?.resetFields()
  Object.assign(form, {
    id: null,
    subject: '',
    paper: '',
    question: '',
    passRate: '',
    examCount: ''
  })
}

onMounted(() => {
  loadData()
})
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

:deep(.el-table__row:hover) {
  background: #f8fbfd !important;
}

.btn-success {
  background: #52c41a;
  border-color: #52c41a;
  color: #fff;
}

.btn-success:hover {
  background: #73d13d;
  border-color: #73d13d;
}

.btn-danger {
  background: #9b59b6;
  border-color: #9b59b6;
  color: #fff;
}

.btn-danger:hover {
  background: #8e44ad;
  border-color: #8e44ad;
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
