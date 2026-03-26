<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '../../stores/auth'
import { Lock, Mail, User, Loader2, ArrowRight } from 'lucide-vue-next'

const router = useRouter()
const auth = useAuthStore()

const form = ref({
  name: '',
  email: '',
  password: '',
  password_confirmation: ''
})

const loading = ref(false)
const error = ref(null)

const handleRegister = async () => {
  loading.value = true
  error.value = null
  const success = await auth.register(form.value)
  if (success) {
    router.push('/dashboard')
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
          <h1 class="text-3xl font-black text-slate-900 tracking-tighter uppercase italic mb-2">Create <span class="text-blue-600 underline underline-offset-8 decoration-blue-500/20">Account</span></h1>
          <p class="text-slate-500 font-medium tracking-wide">Join our elite learning community today.</p>
        </div>

        <form @submit.prevent="handleRegister" class="space-y-6">
          <div v-if="error" class="p-4 bg-red-50 text-red-600 rounded-xl text-sm font-bold border border-red-100 uppercase tracking-widest text-center animate-in slide-in-from-top-2">
            {{ error }}
          </div>

          <div class="space-y-4">
            <div class="group">
              <label class="block text-xs font-black text-slate-500 uppercase tracking-widest mb-2 px-1">Full Name</label>
              <div class="relative">
                <User class="absolute left-4 top-1/2 -translate-y-1/2 text-slate-400 group-focus-within:text-blue-600 transition-colors" size="18" />
                <input 
                  v-model="form.name"
                  type="text" 
                  placeholder="John Doe"
                  class="w-full bg-slate-50 border-2 border-slate-100 rounded-xl py-4 pl-12 pr-4 text-sm font-semibold focus:border-blue-600 focus:ring-0 transition-all placeholder:text-slate-400"
                  required
                >
              </div>
            </div>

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

          <button 
            type="submit" 
            :disabled="loading"
            class="w-full bg-blue-600 text-white py-5 rounded-xl font-black text-sm uppercase tracking-[0.2em] shadow-2xl shadow-blue-500/30 hover:bg-black hover:text-white hover:shadow-black/20 transition-all flex items-center justify-center gap-3 active:scale-95 disabled:opacity-70 group"
          >
            <Loader2 v-if="loading" class="animate-spin" size="20" />
            <span v-else class="flex items-center gap-3">
               Register <ArrowRight size="18" class="group-hover:translate-x-1 transition-transform" />
            </span>
          </button>
        </form>

        <div class="mt-12 text-center">
            <p class="text-xs font-bold text-slate-400 uppercase tracking-widest">
                Already have account? <router-link to="/login" class="text-blue-600 hover:underline decoration-blue-500/20">Sign In instead</router-link>
            </p>
        </div>
      </div>
    </div>
  </div>
</template>
