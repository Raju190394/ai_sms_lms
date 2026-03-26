<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '../../stores/auth'
import { Lock, Mail, Loader2, ArrowRight, Github } from 'lucide-vue-next'

const router = useRouter()
const auth = useAuthStore()

const form = ref({
  email: '',
  password: ''
})

const loading = ref(false)
const error = ref(null)

const handleLogin = async () => {
  loading.value = true
  error.value = null
  const success = await auth.login(form.value)
  if (success) {
    router.push(auth.isAdmin ? '/admin' : '/dashboard')
  } else {
    error.value = auth.error
  }
  loading.value = false
}
</script>

<template>
  <div class="h-full flex items-center justify-center p-6 bg-slate-50 min-h-screen">
    <div class="max-w-md w-full animate-in fade-in slide-in-from-bottom-10 duration-700">
      <div class="bg-white rounded-3xl shadow-2xl shadow-slate-200/50 p-10 border border-slate-100 ring-1 ring-slate-50 transform transition-all group active:scale-[0.99]">
        <div class="flex flex-col items-center justify-center mb-10 text-center">
          <div class="w-16 h-16 bg-blue-600 rounded-2xl flex items-center justify-center font-bold text-white shadow-xl shadow-blue-500/30 mb-6 group-hover:rotate-6 transition-transform">
             <span class="text-3xl font-black italic">A</span>
          </div>
          <h1 class="text-3xl font-black text-slate-900 tracking-tighter uppercase italic mb-2">Login To <span class="text-blue-600 underline underline-offset-8 decoration-blue-500/20">Elite</span></h1>
          <p class="text-slate-500 font-medium tracking-wide">Enter your details to access your dashboard.</p>
        </div>

        <form @submit.prevent="handleLogin" class="space-y-6">
          <div v-if="error" class="p-4 bg-red-50 text-red-600 rounded-xl text-sm font-bold border border-red-100 uppercase tracking-widest text-center animate-in slide-in-from-top-2">
            {{ error }}
          </div>

          <div class="space-y-4">
            <div class="group">
              <label class="block text-xs font-black text-slate-500 uppercase tracking-widest mb-2 px-1">Email Address</label>
              <div class="relative">
                <Mail class="absolute left-4 top-1/2 -translate-y-1/2 text-slate-400 group-focus-within:text-blue-600 transition-colors" size="18" />
                <input 
                  v-model="form.email"
                  type="email" 
                  placeholder="john@example.com"
                  class="w-full bg-slate-50 border-2 border-slate-100 rounded-xl py-4 pl-12 pr-4 text-sm font-semibold focus:border-blue-600 focus:ring-0 transition-all placeholder:text-slate-400"
                  required
                >
              </div>
            </div>

            <div class="group">
              <label class="block text-xs font-black text-slate-500 uppercase tracking-widest mb-2 px-1">Password</label>
              <div class="relative">
                <Lock class="absolute left-4 top-1/2 -translate-y-1/2 text-slate-400 group-focus-within:text-blue-600 transition-colors" size="18" />
                <input 
                  v-model="form.password"
                  type="password" 
                  placeholder="••••••••"
                  class="w-full bg-slate-50 border-2 border-slate-100 rounded-xl py-4 pl-12 pr-4 text-sm font-semibold focus:border-blue-600 focus:ring-0 transition-all placeholder:text-slate-400"
                  required
                >
              </div>
            </div>
          </div>

          <div class="flex items-center justify-between px-1">
             <label class="flex items-center gap-2 cursor-pointer group">
                <input type="checkbox" class="w-4 h-4 rounded border-slate-200 text-blue-600 focus:ring-blue-500">
                <span class="text-xs font-bold text-slate-500 uppercase tracking-widest">Remember Me</span>
             </label>
             <a href="#" class="text-xs font-black text-blue-600 uppercase tracking-widest hover:underline decoration-blue-500/20">Forgot Password?</a>
          </div>

          <button 
            type="submit" 
            :disabled="loading"
            class="w-full bg-blue-600 text-white py-5 rounded-xl font-black text-sm uppercase tracking-[0.2em] shadow-2xl shadow-blue-500/30 hover:bg-black hover:text-white hover:shadow-black/20 transition-all flex items-center justify-center gap-3 active:scale-95 disabled:opacity-70 group"
          >
            <Loader2 v-if="loading" class="animate-spin" size="20" />
            <span v-else class="flex items-center gap-3">
               Sign In <ArrowRight size="18" class="group-hover:translate-x-1 transition-transform" />
            </span>
          </button>
        </form>

        <div class="mt-10 pt-10 border-t border-slate-100 text-center">
            <p class="text-xs font-bold text-slate-500 uppercase tracking-widest mb-6 underline decoration-slate-200 decoration-4 underline-offset-8">Or Continue With</p>
            <div class="grid grid-cols-2 gap-4 px-2">
                <button class="bg-slate-50 border-2 border-slate-100 p-4 rounded-xl hover:bg-white hover:border-blue-600 hover:shadow-lg transition-all flex items-center justify-center gap-2 group transform hover:scale-105 active:scale-95">
                   <div class="w-5 h-5 bg-black rounded-full flex items-center justify-center"><Github size="12" class="text-white" /></div>
                   <span class="text-[10px] font-black uppercase tracking-widest text-slate-700">Github</span>
                </button>
                <button class="bg-slate-50 border-2 border-slate-100 p-4 rounded-xl hover:bg-white hover:border-blue-600 hover:shadow-lg transition-all flex items-center justify-center gap-2 group transform hover:scale-105 active:scale-95">
                   <div class="w-5 h-5 bg-red-600 rounded-full flex items-center justify-center text-[10px] font-black text-white italic">G</div>
                   <span class="text-[10px] font-black uppercase tracking-widest text-slate-700">Google</span>
                </button>
            </div>
            <p class="mt-12 text-xs font-bold text-slate-400 uppercase tracking-widest">
                New to platform? <router-link to="/register" class="text-blue-600 hover:underline decoration-blue-500/20">Create Account</router-link>
            </p>
        </div>
      </div>
    </div>
  </div>
</template>
