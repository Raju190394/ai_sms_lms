<script setup>
import { ref } from 'vue'
import { LayoutDashboard, BookOpen, Clock, Star, Trophy, ArrowRight, User, CheckCircle } from 'lucide-vue-next'

const stats = [
    { label: 'Courses Enrolled', value: 3, icon: BookOpen, color: 'bg-blue-600' },
    { label: 'Completed Lessons', value: 12, icon: CheckCircle, color: 'bg-emerald-500' },
    { label: 'Hours Studied', value: 45, icon: Clock, color: 'bg-indigo-600' },
    { label: 'Quiz Average', value: '88%', icon: Trophy, color: 'bg-amber-500' }
]

const recentCourses = [
    { title: 'Fullstack Laravel & Vue.js', progress: 45, lastWatched: 'Lesson 4: Sanctum Auth', instructor: 'Sagar' },
    { title: 'Advanced React Native', progress: 12, lastWatched: 'Lesson 2: Navigation', instructor: 'Rahul' }
]
</script>

<template>
  <div class="px-6 lg:px-12 py-10 bg-slate-50 min-h-screen">
      <div class="flex items-center justify-between mb-12">
          <div>
            <h1 class="text-4xl font-black text-slate-900 tracking-tighter uppercase italic leading-none mb-3">Welcome Back, <span class="text-blue-600 underline">Student</span></h1>
            <p class="text-slate-500 font-medium tracking-wide">Continue your learning journey where you left off.</p>
          </div>
          <div class="hidden sm:flex items-center gap-4">
              <div class="text-right">
                <div class="h-2 w-32 bg-slate-200 rounded-full overflow-hidden mb-2">
                    <div class="h-full bg-blue-600 w-3/4 rounded-full shadow-lg"></div>
                </div>
                <span class="text-[10px] font-black uppercase text-slate-400 tracking-widest leading-none">Overall Progress: 75%</span>
              </div>
          </div>
      </div>

      <!-- Stats Grid -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-8 mb-16">
          <div v-for="s in stats" :key="s.label" class="bg-white p-8 rounded-3xl shadow-2xl shadow-slate-200/50 border border-slate-100 ring-1 ring-slate-50 group hover:-translate-y-2 transition-all cursor-pointer">
              <div :class="s.color" class="w-14 h-14 rounded-2xl flex items-center justify-center text-white mb-6 shadow-xl group-hover:rotate-12 transition-transform">
                  <component :is="s.icon" size="28" />
              </div>
              <h4 class="text-xs font-black text-slate-400 uppercase tracking-[0.2em] mb-2">{{ s.label }}</h4>
              <p class="text-4xl font-black text-slate-900 italic tracking-tighter">{{ s.value }}</p>
          </div>
      </div>

      <!-- Content Sections -->
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-12">
          <div class="lg:col-span-2 space-y-8">
              <div class="flex items-center justify-between px-2">
                <h3 class="text-xl font-black text-slate-900 tracking-tighter uppercase italic">Recent <span class="text-blue-600">Courses</span></h3>
                <router-link to="/courses" class="text-xs font-black text-blue-600 uppercase tracking-widest hover:underline decoration-blue-500/20">View All</router-link>
              </div>

              <div class="bg-white rounded-3xl overflow-hidden shadow-2xl shadow-slate-200/50 border border-slate-100 ring-1 ring-slate-50 divide-y divide-slate-100">
                  <div v-for="c in recentCourses" :key="c.title" class="p-8 hover:bg-slate-50 transition-colors group cursor-pointer">
                      <div class="flex flex-col md:flex-row md:items-center justify-between gap-6">
                          <div class="flex items-center gap-6">
                              <div class="w-20 h-20 bg-slate-100 rounded-2xl overflow-hidden group-hover:scale-105 transition-transform flex-shrink-0 border border-slate-200 shadow-inner">
                                  <img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80" alt="" class="w-full h-full object-cover">
                              </div>
                              <div>
                                  <h4 class="text-lg font-black text-slate-900 tracking-tight uppercase italic mb-2">{{ c.title }}</h4>
                                  <p class="text-[10px] font-black text-slate-400 uppercase tracking-widest mb-4">Instructor: <span class="text-blue-600">{{ c.instructor }}</span></p>
                                  <p class="text-xs font-bold text-slate-500 flex items-center gap-2 italic">
                                      <Clock size="14" class="text-blue-500" /> Currently At: <span class="text-slate-800">{{ c.lastWatched }}</span>
                                  </p>
                              </div>
                          </div>
                          <div class="flex flex-col items-end gap-6 text-right">
                              <div class="text-right">
                                <span class="text-2xl font-black text-slate-900 italic tracking-tighter">{{ c.progress }}%</span>
                                <div class="h-1.5 w-40 md:w-56 bg-slate-100 rounded-full overflow-hidden mt-1 mt-2 inline-block">
                                    <div :style="{ width: c.progress + '%' }" class="h-full bg-blue-600 rounded-full shadow-lg"></div>
                                </div>
                              </div>
                              <button class="bg-blue-600 hover:bg-black text-white px-6 py-2.5 rounded-xl font-black text-[10px] uppercase tracking-widest transition-all shadow-lg active:scale-95 flex items-center gap-2">
                                  Resume <ArrowRight size="14" />
                              </button>
                          </div>
                      </div>
                  </div>
              </div>
          </div>

          <aside class="space-y-8">
              <div class="bg-primary-900 text-white p-10 rounded-3xl shadow-2xl shadow-blue-900/40 relative overflow-hidden group">
                  <div class="absolute inset-0 bg-blue-600/20 blur-3xl group-hover:bg-blue-600/40 transition-all"></div>
                  <div class="relative z-10">
                      <h4 class="text-xs font-black text-blue-400 uppercase tracking-[0.3em] mb-4">Elite Premium</h4>
                      <h3 class="text-2xl font-black tracking-tighter italic uppercase mb-6 leading-tight leading-none italic">GET UNLIMITED <br/> ACCESS <br/> TO ALL CONTENT</h3>
                      <button class="w-full bg-white text-primary-900 py-4 rounded-2xl font-black text-sm uppercase tracking-widest hover:bg-blue-500 hover:text-white transition-all shadow-xl active:scale-95">Upgrade Now</button>
                  </div>
              </div>

              <div class="bg-white p-8 rounded-3xl shadow-2xl shadow-slate-200/50 border border-slate-100 ring-1 ring-slate-50">
                  <h4 class="text-lg font-black text-slate-900 tracking-tighter uppercase italic mb-8 border-b border-slate-100 pb-4">Upcoming <span class="text-blue-600">Quizzes</span></h4>
                  <div class="space-y-6">
                      <div class="flex items-center gap-4 group cursor-pointer">
                          <div class="w-12 h-12 bg-amber-100 rounded-xl flex items-center justify-center text-amber-600 group-hover:bg-amber-500 group-hover:text-white transition-all">
                              <Star size="20" fill="currentColor" />
                          </div>
                          <div>
                              <p class="text-[10px] font-black text-slate-400 uppercase tracking-widest mb-1">Laravel Sanctum</p>
                              <p class="text-sm font-black text-slate-800 tracking-tight uppercase italic underline decoration-blue-500/20">Module 4 Quiz</p>
                          </div>
                      </div>
                       <div class="flex items-center gap-4 group cursor-pointer">
                          <div class="w-12 h-12 bg-blue-100 rounded-xl flex items-center justify-center text-blue-600 group-hover:bg-blue-500 group-hover:text-white transition-all">
                              <Star size="20" fill="currentColor" />
                          </div>
                          <div>
                              <p class="text-[10px] font-black text-slate-400 uppercase tracking-widest mb-1">Vue Storefront</p>
                              <p class="text-sm font-black text-slate-800 tracking-tight uppercase italic underline decoration-blue-500/20">Final Project</p>
                          </div>
                      </div>
                  </div>
              </div>
          </aside>
      </div>
  </div>
</template>
