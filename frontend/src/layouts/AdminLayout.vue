<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { 
  LayoutDashboard, 
  FileText, 
  Users, 
  Settings, 
  Search, 
  ChevronDown, 
  ChevronRight,
  Bell,
  User,
  LogOut,
  HelpCircle,
  FolderOpen,
  Box,
  Layout,
  PenTool
} from 'lucide-vue-next'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const auth = useAuthStore()
const sidebarOpen = ref(true)

const menuItems = [
  { name: 'Dashboard', icon: LayoutDashboard, path: '/admin' },
  { name: 'Pages', icon: FileText, path: '/admin/pages', active: true },
  { name: 'Admin', icon: Users, children: [
    { name: 'Sub Item 1', path: '#' },
    { name: 'Sub Item 2', path: '#' }
  ]},
  { name: 'Helpers', icon: Box, children: [
    { name: 'Sub Item 1', path: '#' }
  ]},
  { name: 'Media manager', icon: FolderOpen, path: '#' },
  { name: 'Config', icon: Settings, path: '#' },
  { name: 'Api tester', icon: PenTool, path: '#' },
  { name: 'Page Designer', icon: Layout, path: '#' }
]

const toggleSidebar = () => sidebarOpen.value = !sidebarOpen.value

const logout = () => {
  auth.logout()
  router.push('/login')
}
</script>

<template>
  <div class="min-h-screen bg-slate-50 flex">
    <!-- Sidebar -->
    <aside 
      class="bg-[#2c3e50] text-slate-300 w-64 flex-shrink-0 transition-all duration-300 transform"
      :class="{ '-translate-x-full': !sidebarOpen, 'w-0': !sidebarOpen }"
    >
      <div class="p-6 flex items-center gap-3 border-b border-white/10">
        <div class="w-8 h-8 bg-accent-500 rounded flex items-center justify-center font-bold text-white">L</div>
        <h1 class="font-bold text-xl text-white tracking-tight">Open <span class="text-slate-400">Admin</span></h1>
      </div>

      <div class="px-4 py-6">
        <div class="relative group">
          <span class="absolute inset-y-0 left-0 flex items-center pl-3">
            <Search size="18" class="text-slate-500 group-hover:text-blue-400 transition-colors" />
          </span>
          <input 
            type="text" 
            placeholder="Search..." 
            class="w-full bg-[#1c2834] border-none rounded-md py-2 pl-10 pr-4 text-sm focus:ring-1 focus:ring-blue-500 placeholder-slate-500 transition-all"
          >
        </div>
      </div>

      <nav class="space-y-1 px-2 overflow-y-auto">
        <template v-for="item in menuItems" :key="item.name">
          <div v-if="item.children">
            <button class="w-full flex items-center justify-between px-4 py-2.5 rounded-md hover:bg-[#34495e] hover:text-white transition-all text-sm group">
              <div class="flex items-center gap-3">
                <component :is="item.icon" size="18" class="text-slate-400 group-hover:text-blue-400" />
                <span>{{ item.name }}</span>
              </div>
              <ChevronDown size="14" class="text-slate-500" />
            </button>
          </div>
          <router-link 
            v-else
            :to="item.path" 
            class="flex items-center gap-3 px-4 py-2.5 rounded-md transition-all text-sm group"
            :class="item.active ? 'bg-[#3b82f6] text-white shadow-lg' : 'hover:bg-[#34495e] hover:text-white'"
          >
            <component :is="item.icon" size="18" :class="item.active ? 'text-white' : 'text-slate-400 group-hover:text-blue-400'" />
            <span>{{ item.name }}</span>
          </router-link>
        </template>
      </nav>
    </aside>

    <!-- Main Content -->
    <main class="flex-1 overflow-x-hidden flex flex-col">
      <!-- Navbar -->
      <header class="bg-white border-b border-slate-200 h-16 flex items-center justify-between px-6 sticky top-0 z-10 shadow-sm">
        <div class="flex items-center gap-6">
          <button @click="toggleSidebar" class="p-2 hover:bg-slate-100 rounded-md transition-colors">
            <LayoutDashboard v-if="!sidebarOpen" size="20" class="text-slate-600" />
            <svg v-else class="w-6 h-6 text-slate-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
            </svg>
          </button>
        </div>

        <div class="flex items-center gap-4">
          <button class="p-2 hover:bg-slate-100 rounded-md relative group transition-colors">
            <Bell size="20" class="text-slate-600 group-hover:text-blue-600" />
            <span class="absolute top-1 right-1 w-2 h-2 bg-red-500 rounded-full border-2 border-white"></span>
          </button>
          
          <div class="h-8 w-px bg-slate-200 mx-2"></div>
          
          <div class="relative group cursor-pointer flex items-center gap-3">
            <div class="text-right hidden sm:block">
              <p class="text-sm font-semibold text-slate-800 leading-none">Administrator</p>
              <p class="text-xs text-slate-500 mt-0.5">Admin Role</p>
            </div>
            <div class="w-10 h-10 bg-slate-200 rounded-full flex items-center justify-center overflow-hidden border-2 border-white shadow-sm ring-1 ring-slate-100">
              <User size="20" class="text-slate-500" />
            </div>
            
            <!-- Dropdown -->
            <div class="absolute right-0 top-full mt-2 w-48 bg-white rounded-lg shadow-xl border border-slate-200 py-1 hidden group-hover:block animate-in fade-in slide-in-from-top-2">
              <a href="#" class="flex items-center gap-2 px-4 py-2 text-sm text-slate-700 hover:bg-slate-50">
                <User size="16" /> Profile
              </a>
              <a href="#" class="flex items-center gap-2 px-4 py-2 text-sm text-slate-700 hover:bg-slate-50">
                <Settings size="16" /> Settings
              </a>
              <div class="border-t border-slate-100 my-1"></div>
              <button @click="logout" class="w-full flex items-center gap-2 px-4 py-2 text-sm text-red-600 hover:bg-red-50">
                <LogOut size="16" /> Logout
              </button>
            </div>
          </div>
        </div>
      </header>

      <!-- Page Content -->
      <div class="flex-1 p-6 lg:p-10 max-w-7xl w-full mx-auto">
        <slot />
      </div>

      <!-- Footer -->
      <footer class="p-6 text-center text-slate-500 text-sm border-t border-slate-200 bg-white/50 backdrop-blur">
        &copy; 2026 AI LMS. Built with Laravel and Vue.js. All rights reserved.
      </footer>
    </main>
  </div>
</template>

<style scoped>
.router-link-active {
  background-color: #3b82f6;
  color: white;
}
</style>
