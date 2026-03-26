<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { 
  LayoutDashboard, 
  BookOpen, 
  Settings, 
  Search, 
  Bell,
  User,
  LogOut,
  FolderOpen
} from 'lucide-vue-next'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const auth = useAuthStore()
const sidebarOpen = ref(true)

const menuItems = [
  { name: 'Dashboard', icon: LayoutDashboard, path: '/dashboard' },
  { name: 'My Courses', icon: BookOpen, path: '/dashboard/courses' },
  { name: 'Browse', icon: Search, path: '/courses' },
  { name: 'Collections', icon: FolderOpen, path: '#' },
  { name: 'Settings', icon: Settings, path: '#' }
]

const toggleSidebar = () => sidebarOpen.value = !sidebarOpen.value

const logout = () => {
  auth.logout()
  router.push('/login')
}
</script>

<template>
  <div class="min-h-screen bg-slate-50 flex font-sans">
    <!-- Sidebar -->
    <aside 
      class="bg-white border-r border-slate-200 w-72 flex-shrink-0 transition-all duration-300 transform"
      :class="{ '-translate-x-full': !sidebarOpen, 'w-0': !sidebarOpen }"
    >
      <div class="p-8 flex items-center gap-4 border-b border-slate-100">
        <div class="w-10 h-10 bg-blue-600 rounded-xl flex items-center justify-center font-bold text-white shadow-lg shadow-blue-500/20">A</div>
        <h1 class="font-black text-2xl text-slate-900 tracking-tighter uppercase italic">AI <span class="text-blue-600">LMS</span></h1>
      </div>

      <nav class="p-6 space-y-4">
        <router-link 
          v-for="item in menuItems" 
          :key="item.name"
          :to="item.path" 
          class="flex items-center gap-4 px-6 py-4 rounded-2xl transition-all text-xs font-black uppercase tracking-widest group"
          :class="$route.path === item.path ? 'bg-blue-600 text-white shadow-2xl shadow-blue-600/30' : 'text-slate-500 hover:bg-slate-50 hover:text-slate-900'"
        >
          <component :is="item.icon" size="20" :class="$route.path === item.path ? 'text-white' : 'text-slate-400 group-hover:text-blue-600 transition-colors'" />
          <span>{{ item.name }}</span>
        </router-link>
      </nav>

      <div class="absolute bottom-8 left-0 w-full px-6">
          <div class="bg-slate-900 p-8 rounded-3xl text-white relative overflow-hidden group">
              <div class="absolute inset-0 bg-blue-600/20 blur-3xl group-hover:bg-blue-600/40 transition-all"></div>
              <div class="relative z-10 text-center">
                  <h4 class="text-[10px] font-black uppercase tracking-[0.2em] mb-4 text-blue-400">Support Center</h4>
                  <p class="text-xs font-bold mb-6 italic opacity-80 leading-relaxed tracking-wide leading-none">Need help with your learning journey?</p>
                  <button class="w-full bg-white text-slate-900 py-3 rounded-xl font-black text-[10px] tracking-widest uppercase hover:bg-blue-600 hover:text-white transition-all active:scale-95 shadow-xl">Contact Us</button>
              </div>
          </div>
      </div>
    </aside>

    <!-- Main Content -->
    <main class="flex-1 overflow-x-hidden flex flex-col">
      <!-- Navbar -->
      <header class="bg-white/80 backdrop-blur border-b border-slate-100 h-24 flex items-center justify-between px-10 sticky top-0 z-10 shadow-sm">
        <div class="flex items-center gap-8">
          <button @click="toggleSidebar" class="p-3 text-slate-600 hover:bg-slate-50 rounded-2xl transition-all shadow-sm active:scale-9x bg-slate-50">
            <svg v-if="sidebarOpen" class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
            </svg>
             <LayoutDashboard v-else size="24" />
          </button>
        </div>

        <div class="flex items-center gap-6">
          <div class="hidden sm:flex bg-slate-100 rounded-full px-5 py-2.5 items-center gap-3 border border-slate-200 shadow-inner">
              <Search size="16" class="text-slate-400" />
              <input type="text" placeholder="Search anything..." class="bg-transparent border-none text-xs font-bold text-slate-900 placeholder:text-slate-400 focus:ring-0 w-48">
          </div>

          <div class="h-8 w-px bg-slate-100 mx-2"></div>

          <button class="p-3 bg-slate-50 text-slate-600 hover:bg-blue-600 hover:text-white rounded-2xl transition-all relative group shadow-sm active:scale-90">
            <Bell size="20" />
            <span class="absolute top-2 right-2 w-2.5 h-2.5 bg-red-500 rounded-full border-2 border-white animate-bounce shadow-lg shadow-red-500/20"></span>
          </button>
          
          <div class="relative group cursor-pointer flex items-center gap-4">
            <div class="text-right hidden sm:block">
              <p class="text-xs font-black text-slate-900 tracking-tighter uppercase italic leading-none">{{ auth.user?.name || 'Student' }}</p>
              <p class="text-[10px] text-blue-600 font-black uppercase tracking-widest mt-0.5">{{ auth.user?.roles?.[0] || 'Member' }}</p>
            </div>
            <div class="w-14 h-14 bg-slate-100 rounded-2xl flex items-center justify-center overflow-hidden border-2 border-slate-100 shadow-xl group-hover:scale-105 transition-transform ring-4 ring-slate-50">
              <User size="24" class="text-slate-400" />
            </div>
            
            <!-- Dropdown -->
            <div class="absolute right-0 top-full mt-4 w-48 bg-white rounded-2xl shadow-2xl border border-slate-100 py-2 hidden group-hover:block animate-in fade-in slide-in-from-top-2 ring-1 ring-slate-50">
              <a href="#" class="flex items-center gap-2 px-6 py-3 text-xs font-black text-slate-700 hover:bg-slate-50 uppercase tracking-widest">
                <User size="16" /> Profile
              </a>
              <a href="#" class="flex items-center gap-2 px-6 py-3 text-xs font-black text-slate-700 hover:bg-slate-50 uppercase tracking-widest">
                <Settings size="16" /> Settings
              </a>
              <div class="border-t border-slate-100 my-2 mx-4"></div>
              <button @click="logout" class="w-full flex items-center gap-2 px-6 py-3 text-xs font-black text-red-600 hover:bg-red-50 uppercase tracking-widest">
                <LogOut size="16" /> Logout
              </button>
            </div>
          </div>
        </div>
      </header>

      <!-- Page Content -->
      <div class="flex-1">
        <slot />
      </div>
    </main>
  </div>
</template>
