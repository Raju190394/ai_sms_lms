import { createRouter, createWebHistory } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const routes = [
  {
    path: '/',
    name: 'home',
    component: () => import('../views/Home.vue'),
    meta: { layout: 'PublicLayout' }
  },
  {
    path: '/login',
    name: 'login',
    component: () => import('../views/auth/Login.vue'),
    meta: { layout: 'AuthLayout', guest: true }
  },
  {
    path: '/register',
    name: 'register',
    component: () => import('../views/auth/Register.vue'),
    meta: { layout: 'AuthLayout', guest: true }
  },
  {
    path: '/dashboard',
    name: 'dashboard',
    component: () => import('../views/dashboard/Index.vue'),
    meta: { layout: 'AppLayout', auth: true }
  },
  {
    path: '/courses',
    name: 'courses',
    component: () => import('../views/courses/List.vue'),
    meta: { layout: 'AppLayout' }
  },
  {
    path: '/courses/:slug',
    name: 'course-detail',
    component: () => import('../views/courses/Detail.vue'),
    meta: { layout: 'PublicLayout' }
  },
  {
    path: '/courses/:slug/play',
    name: 'course-player',
    component: () => import('../views/courses/Player.vue'),
    meta: { auth: true }
  },
  {
    path: '/admin',
    name: 'admin',
    component: () => import('../views/admin/Dashboard.vue'),
    meta: { layout: 'AdminLayout', auth: true, roles: ['Admin'] }
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const auth = useAuthStore()
  
  if (to.meta.auth && !auth.user) {
    next('/login')
  } else if (to.meta.guest && auth.user) {
    next('/dashboard')
  } else if (to.meta.roles && (!auth.user || !to.meta.roles.some(role => auth.user.roles.includes(role)))) {
    next('/dashboard')
  } else {
    next()
  }
})

export default router
