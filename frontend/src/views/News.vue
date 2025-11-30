<template>
  <div class="news">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>资讯管理</span>
          <el-button type="primary" @click="handleAdd">
            <el-icon><Plus /></el-icon>
            发布资讯
          </el-button>
        </div>
      </template>

      <el-form :inline="true" :model="queryParams">
        <el-form-item label="标题">
          <el-input v-model="queryParams.title" placeholder="请输入标题" clearable style="width: 200px" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="handleQuery">查询</el-button>
          <el-button @click="resetQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table :data="tableData" border stripe v-loading="loading">
        <el-table-column type="index" label="序号" width="60" />
        <el-table-column prop="title" label="标题" min-width="200" show-overflow-tooltip />
        <el-table-column prop="introduction" label="简介" min-width="250" show-overflow-tooltip />
        <el-table-column prop="image" label="封面图" width="100">
          <template #default="{ row }">
            <el-image 
              v-if="row.image" 
              :src="row.image" 
              :preview-src-list="[row.image]"
              fit="cover"
              style="width: 60px; height: 40px; border-radius: 4px; cursor: pointer"
            />
            <span v-else style="color: #999">无图片</span>
          </template>
        </el-table-column>
        <el-table-column prop="createdAt" label="发布时间" width="180" />
        <el-table-column label="操作" width="240" fixed="right">
          <template #default="{ row }">
            <el-button size="small" class="btn-info" @click="handleDetail(row)">
              查看
            </el-button>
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
      <el-form :model="form" :rules="rules" ref="formRef" label-width="80px">
        <el-form-item label="标题" prop="title">
          <el-input v-model="form.title" placeholder="请输入资讯标题" maxlength="100" show-word-limit />
        </el-form-item>
        <el-form-item label="简介" prop="introduction">
          <el-input 
            v-model="form.introduction" 
            type="textarea" 
            :rows="3" 
            placeholder="请输入资讯简介"
            maxlength="200"
            show-word-limit
          />
        </el-form-item>
        <el-form-item label="封面图" prop="image">
          <el-input v-model="form.image" placeholder="请输入图片URL地址" />
          <div v-if="form.image" style="margin-top: 10px">
            <el-image :src="form.image" style="width: 200px; height: 120px; border-radius: 4px" fit="cover" />
          </div>
        </el-form-item>
        <el-form-item label="内容" prop="content">
          <el-input 
            v-model="form.content" 
            type="textarea" 
            :rows="10" 
            placeholder="请输入资讯内容"
            maxlength="5000"
            show-word-limit
          />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="handleSubmit" :loading="submitLoading">
          确定
        </el-button>
      </template>
    </el-dialog>

    <!-- 详情对话框 -->
    <el-dialog v-model="detailVisible" title="资讯详情" width="800px">
      <el-descriptions :column="1" border>
        <el-descriptions-item label="标题" label-class-name="detail-label">
          <span style="font-size: 16px; font-weight: 600">{{ detailData.title }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="简介" label-class-name="detail-label">
          {{ detailData.introduction || '无' }}
        </el-descriptions-item>
        <el-descriptions-item label="封面图" label-class-name="detail-label">
          <el-image 
            v-if="detailData.image" 
            :src="detailData.image" 
            :preview-src-list="[detailData.image]"
            style="max-width: 400px; max-height: 300px; border-radius: 4px; cursor: pointer" 
            fit="contain"
          />
          <span v-else style="color: #999">无图片</span>
        </el-descriptions-item>
        <el-descriptions-item label="发布时间" label-class-name="detail-label">
          {{ detailData.createdAt }}
        </el-descriptions-item>
        <el-descriptions-item label="内容" label-class-name="detail-label">
          <div style="white-space: pre-wrap; line-height: 1.8; padding: 10px 0">
            {{ detailData.content || '无内容' }}
          </div>
        </el-descriptions-item>
      </el-descriptions>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { getNewsPage, saveNews, updateNews, deleteNews } from '@/api/news'
import { ElMessage, ElMessageBox } from 'element-plus'

const tableData = ref([])
const total = ref(0)
const loading = ref(false)
const dialogVisible = ref(false)
const detailVisible = ref(false)
const dialogTitle = ref('')
const formRef = ref()
const submitLoading = ref(false)

const queryParams = reactive({
  current: 1,
  size: 10,
  title: ''
})

const form = reactive({
  id: null,
  title: '',
  introduction: '',
  image: '',
  content: ''
})

const detailData = ref({})

const rules = {
  title: [{ required: true, message: '请输入标题', trigger: 'blur' }],
  introduction: [{ required: true, message: '请输入简介', trigger: 'blur' }],
  image: [{ required: true, message: '请输入图片地址', trigger: 'blur' }],
  content: [{ required: true, message: '请输入内容', trigger: 'blur' }]
}

const loadData = async () => {
  loading.value = true
  try {
    console.log('开始加载资讯数据，参数:', queryParams)
    const res = await getNewsPage(queryParams)
    console.log('API响应:', res)
    
    if (res && res.data) {
      tableData.value = res.data.records || []
      total.value = res.data.total || 0
      console.log('数据加载成功，记录数:', tableData.value.length)
    } else {
      console.error('响应数据格式错误:', res)
      ElMessage.error('数据格式错误')
    }
  } catch (error) {
    console.error('加载数据失败:', error)
    console.error('错误详情:', error.response || error.message)
    ElMessage.error(error.message || '加载数据失败，请检查网络连接')
  } finally {
    loading.value = false
  }
}

const handleQuery = () => {
  queryParams.current = 1
  loadData()
}

const resetQuery = () => {
  queryParams.title = ''
  queryParams.current = 1
  loadData()
}

const handleAdd = () => {
  dialogTitle.value = '发布资讯'
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑资讯'
  Object.assign(form, { ...row })
  dialogVisible.value = true
}

const handleDetail = (row) => {
  detailData.value = { ...row }
  detailVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm('确定要删除该资讯吗？删除后将无法恢复。', '删除确认', {
    confirmButtonText: '确定删除',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      await deleteNews(row.id)
      ElMessage.success('删除成功')
      // 如果当前页只有一条数据且不是第一页，则返回上一页
      if (tableData.value.length === 1 && queryParams.current > 1) {
        queryParams.current--
      }
      loadData()
    } catch (error) {
      console.error('删除失败:', error)
      ElMessage.error('删除失败')
    }
  }).catch(() => {
    // 用户取消删除
  })
}

const handleSubmit = async () => {
  try {
    await formRef.value.validate()
    submitLoading.value = true
    
    console.log('提交表单数据:', form)
    
    if (form.id) {
      const res = await updateNews(form)
      console.log('更新响应:', res)
      ElMessage.success('修改成功')
    } else {
      const res = await saveNews(form)
      console.log('新增响应:', res)
      ElMessage.success('发布成功')
    }
    
    dialogVisible.value = false
    loadData()
  } catch (error) {
    if (error !== false) { // 不是表单验证失败
      console.error('提交失败:', error)
      console.error('错误详情:', error.response || error.message)
      ElMessage.error(error.response?.data?.message || error.message || '操作失败，请重试')
    }
  } finally {
    submitLoading.value = false
  }
}

const resetForm = () => {
  formRef.value?.resetFields()
  Object.assign(form, {
    id: null,
    title: '',
    introduction: '',
    image: '',
    content: ''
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

.btn-info {
  background: #5dade2;
  border-color: #5dade2;
  color: #fff;
}

.btn-info:hover {
  background: #3498db;
  border-color: #3498db;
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

:deep(.detail-label) {
  font-weight: 600;
  color: #2c3e50;
}

:deep(.el-dialog__header) {
  background: linear-gradient(90deg, #5dade2 0%, #85c1e9 100%);
  padding: 20px;
  margin: 0;
}

:deep(.el-dialog__title) {
  color: white;
  font-weight: 600;
}

:deep(.el-dialog__headerbtn .el-dialog__close) {
  color: white;
}

:deep(.el-dialog__headerbtn:hover .el-dialog__close) {
  color: white;
}
</style>
