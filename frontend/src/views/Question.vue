<template>
  <div class="question">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>题库管理</span>
          <el-button type="primary" @click="handleAdd">新增题目</el-button>
        </div>
      </template>

      <el-form :inline="true">
        <el-form-item label="试卷ID">
          <el-input-number v-model="queryParams.paperId" placeholder="全部" clearable @change="loadData" />
        </el-form-item>
        <el-form-item label="题型">
          <el-select v-model="queryParams.type" placeholder="全部" clearable @change="loadData">
            <el-option label="单选题" :value="0" />
            <el-option label="多选题" :value="1" />
            <el-option label="判断题" :value="2" />
            <el-option label="填空题" :value="3" />
          </el-select>
        </el-form-item>
      </el-form>

      <el-table :data="tableData" border>
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="paperId" label="试卷ID" width="80" />
        <el-table-column prop="questionName" label="题目" show-overflow-tooltip />
        <el-table-column prop="type" label="题型" width="100">
          <template #default="{ row }">
            <el-tag>{{ typeMap[row.type] }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="score" label="分值" width="80" />
        <el-table-column prop="sequence" label="排序" width="80" />
        <el-table-column label="操作" width="180">
          <template #default="{ row }">
            <el-button size="small" @click="handleEdit(row)">编辑</el-button>
            <el-button size="small" type="danger" @click="handleDelete(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <el-pagination
        v-model:current-page="queryParams.current"
        v-model:page-size="queryParams.size"
        :total="total"
        @current-change="loadData"
        layout="total, prev, pager, next"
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
      <el-form :model="form" :rules="rules" ref="formRef" label-width="80px">
        <el-form-item label="所属试卷" prop="paperId">
          <el-input-number v-model="form.paperId" :min="1" style="width: 100%" />
        </el-form-item>
        <el-form-item label="题型" prop="type">
          <el-select v-model="form.type" style="width: 100%">
            <el-option label="单选题" :value="0" />
            <el-option label="多选题" :value="1" />
            <el-option label="判断题" :value="2" />
            <el-option label="填空题" :value="3" />
          </el-select>
        </el-form-item>
        <el-form-item label="题目" prop="questionName">
          <el-input v-model="form.questionName" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="选项" v-if="[0, 1].includes(form.type)">
          <el-input v-model="form.options" type="textarea" :rows="4" placeholder='JSON格式，如：["A. 选项1", "B. 选项2"]' />
        </el-form-item>
        <el-form-item label="答案" prop="answer">
          <el-input v-model="form.answer" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="解析">
          <el-input v-model="form.analysis" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="分值" prop="score">
          <el-input-number v-model="form.score" :min="1" :max="100" />
        </el-form-item>
        <el-form-item label="排序">
          <el-input-number v-model="form.sequence" :min="0" />
          <span style="margin-left: 10px; color: #999; font-size: 12px;">数值越大越靠前</span>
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
import { getQuestionPage, deleteQuestion, saveQuestion, updateQuestion } from '@/api/question'
import { ElMessage, ElMessageBox } from 'element-plus'

const tableData = ref([])
const total = ref(0)
const queryParams = reactive({
  current: 1,
  size: 10,
  type: null,
  paperId: null
})

const typeMap = {
  0: '单选题',
  1: '多选题',
  2: '判断题',
  3: '填空题'
}

const loadData = async () => {
  const res = await getQuestionPage(queryParams)
  tableData.value = res.data.records
  total.value = res.data.total
}

const dialogVisible = ref(false)
const dialogTitle = ref('')
const formRef = ref()
const submitLoading = ref(false)

const form = reactive({
  id: null,
  paperId: null,
  type: 0,
  questionName: '',
  options: '',
  answer: '',
  analysis: '',
  score: 5,
  sequence: 100
})

const rules = {
  paperId: [{ required: true, message: '请选择试卷', trigger: 'change' }],
  type: [{ required: true, message: '请选择题型', trigger: 'change' }],
  questionName: [{ required: true, message: '请输入题目', trigger: 'blur' }],
  answer: [{ required: true, message: '请输入答案', trigger: 'blur' }]
}

const handleAdd = () => {
  dialogTitle.value = '新增题目'
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑题目'
  Object.assign(form, row)
  dialogVisible.value = true
}

const handleSubmit = async () => {
  await formRef.value.validate()
  submitLoading.value = true
  try {
    if (form.id) {
      await updateQuestion(form)
      ElMessage.success('修改成功')
    } else {
      await saveQuestion(form)
      ElMessage.success('新增成功')
    }
    dialogVisible.value = false
    loadData()
  } finally {
    submitLoading.value = false
  }
}

const resetForm = () => {
  formRef.value?.resetFields()
  Object.assign(form, {
    id: null,
    paperId: null,
    type: 0,
    questionName: '',
    options: '',
    answer: '',
    analysis: '',
    score: 5,
    sequence: 100
  })
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除该题目吗？', '提示', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    await deleteQuestion(row.id)
    ElMessage.success('删除成功')
    loadData()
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

:deep(.el-button--primary) {
  background: #5dade2;
  border-color: #5dade2;
}

:deep(.el-button--primary:hover) {
  background: #3498db;
  border-color: #3498db;
}
</style>
