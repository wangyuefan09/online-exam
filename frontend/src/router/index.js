import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/store/user'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/Login.vue')
  },
  {
    path: '/',
    component: () => import('@/views/Layout.vue'),
    redirect: '/home',
    children: [
      {
        path: 'home',
        name: 'Home',
        component: () => import('@/views/Home.vue')
      },
      {
        path: 'profile',
        name: 'Profile',
        component: () => import('@/views/Profile.vue')
      },
      {
        path: 'user',
        name: 'User',
        component: () => import('@/views/User.vue')
      },
      {
        path: 'question',
        name: 'Question',
        component: () => import('@/views/Question.vue')
      },
      {
        path: 'exam-list',
        name: 'ExamList',
        component: () => import('@/views/ExamList.vue')
      },
      {
        path: 'exam-score',
        name: 'ExamScore',
        component: () => import('@/views/ExamScore.vue')
      },
      {
        path: 'exam-record',
        name: 'ExamRecord',
        component: () => import('@/views/ExamRecord.vue')
      },
      {
        path: 'paper',
        name: 'Paper',
        component: () => import('@/views/Paper.vue')
      },
      {
        path: 'student-score-combined',
        name: 'StudentScoreCombined',
        component: () => import('@/views/StudentScoreCombined.vue')
      },
      {
        path: 'student-score',
        name: 'StudentScore',
        component: () => import('@/views/StudentScore.vue')
      },
      {
        path: 'record',
        name: 'Record',
        component: () => import('@/views/Record.vue')
      },
      {
        path: 'news',
        name: 'News',
        component: () => import('@/views/News.vue')
      },
      {
        path: 'statistics',
        name: 'ExamStatistics',
        component: () => import('@/views/ExamStatistics.vue')
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const userStore = useUserStore()
  if (to.path !== '/login' && !userStore.token) {
    next('/login')
  } else {
    next()
  }
})

export default router
