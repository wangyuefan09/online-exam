<template>
  <div class="login-container">
    <div class="login-box">
      <h2>在线考试系统</h2>
      <el-form :model="form" :rules="rules" ref="formRef">
        <el-form-item>
          <el-radio-group v-model="form.userType" style="width: 100%">
            <el-radio label="student">学生登录</el-radio>
            <el-radio label="admin">管理员登录</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item prop="username">
          <el-input 
            v-model="form.username" 
            :placeholder="form.userType === 'student' ? '请输入学号' : '请输入用户名'" 
            prefix-icon="User" 
          />
        </el-form-item>
        <el-form-item prop="password">
          <el-input v-model="form.password" type="password" placeholder="密码" prefix-icon="Lock" @keyup.enter="handleLogin" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" style="width: 100%" @click="handleLogin" :loading="loading">
            登录
          </el-button>
        </el-form-item>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { login } from '@/api/auth'
import { useUserStore } from '@/store/user'

const router = useRouter()
const userStore = useUserStore()
const formRef = ref()
const loading = ref(false)

const form = reactive({
  username: '',
  password: '',
  userType: 'student' // student 或 admin
})

const rules = {
  username: [{ required: true, message: '请输入学号/用户名', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }]
}

const handleLogin = async () => {
  await formRef.value.validate()
  loading.value = true
  try {
    const res = await login(form)
    userStore.setToken(res.data.token)
    userStore.setUserInfo(res.data.user)
    ElMessage.success('登录成功')
    router.push('/')
  } catch (error) {
    console.error(error)
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  background: linear-gradient(135deg, #5dade2 0%, #3498db 100%);
}

.login-box {
  width: 400px;
  padding: 40px;
  background: white;
  border-radius: 10px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
}

.login-box h2 {
  text-align: center;
  margin-bottom: 30px;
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

:deep(.el-radio__input.is-checked .el-radio__inner) {
  background: #5dade2;
  border-color: #5dade2;
}

:deep(.el-radio__input.is-checked + .el-radio__label) {
  color: #5dade2;
}
</style>
