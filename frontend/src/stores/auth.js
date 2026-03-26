import { defineStore } from 'pinia'
import axios from 'axios'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: JSON.parse(localStorage.getItem('user')) || null,
    token: localStorage.getItem('token') || null,
    loading: false,
    error: null,
  }),
  getters: {
    isAdmin: (state) => state.user?.roles?.includes('Admin'),
    isInstructor: (state) => state.user?.roles?.includes('Instructor'),
    isStudent: (state) => state.user?.roles?.includes('Student')
  },
  actions: {
    async fetchUser() {
      try {
        const { data } = await axios.get('/api/user')
        this.setUser(data.user)
      } catch (e) {
        this.clear()
      }
    },
    async login(credentials) {
      this.clear()
      this.loading = true
      try {
        const { data } = await axios.post('/api/login', credentials)
        this.setUser(data.user, data.token)
        return true
      } catch (e) {
        this.error = e.response?.data?.message || 'Login failed'
        return false
      } finally {
        this.loading = false
      }
    },
    async register(payload) {
      this.clear()
      this.loading = true
      try {
        const { data } = await axios.post('/api/register', payload)
        this.setUser(data.user, data.token)
        return true
      } catch (e) {
        this.error = e.response?.data?.message || 'Registration failed'
        return false
      } finally {
        this.loading = false
      }
    },
    logout() {
      axios.post('/api/logout')
      this.clear()
    },
    setUser(user, token = null) {
      this.user = user
      localStorage.setItem('user', JSON.stringify(user))
      if (token) {
        this.token = token
        localStorage.setItem('token', token)
        axios.defaults.headers.common['Authorization'] = `Bearer ${token}`
      }
    },
    clear() {
      this.user = null
      this.token = null
      this.error = null
      localStorage.removeItem('user')
      localStorage.removeItem('token')
      delete axios.defaults.headers.common['Authorization']
    }
  }
})
