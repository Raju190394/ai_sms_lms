<script setup>
import { ShieldCheck, BookOpen, UserCheck, CreditCard, Star, Clock, User, CheckCircle } from 'lucide-vue-next'

const features = [
  { icon: ShieldCheck, title: 'Secure Learning', desc: 'Enterprise-grade security for your data and content.' },
  { icon: BookOpen, title: 'Interactive Lessons', desc: 'Video lessons, quizzes, and collaborative learning.' },
  { icon: UserCheck, title: 'Authorized Access', desc: 'Role-based access control for students and instructors.' },
  { icon: CreditCard, title: 'Safe Payments', desc: 'Secure payment gateway integration with Stripe/Razorpay.' },
]

const courses = [
  { id: 1, title: 'Fullstack Laravel & Vue.js', instructor: 'John Doe', price: '$49.99', students: 1200, rating: 4.8 },
  { id: 2, title: 'Mastering Machine Learning', instructor: 'Jane Smith', price: 'Free', students: 5400, rating: 4.9 },
  { id: 3, title: 'Advanced React Native', instructor: 'Alex Johnson', price: '$79.99', students: 800, rating: 4.7 }
]
</script>

<template>
  <div>
    <!-- Hero Section -->
    <section class="h-[90vh] bg-slate-900 overflow-hidden relative group">
      <div class="absolute inset-0 bg-blue-600/10 backdrop-blur-3xl animate-pulse"></div>
      <div class="h-full max-w-7xl mx-auto px-6 flex flex-col items-center justify-center text-center relative z-10 transition-all duration-1000 group-hover:scale-105">
        <h1 class="text-6xl md:text-8xl font-black text-white italic tracking-tighter leading-none mb-8 animate-in slide-in-from-bottom-10 fade-in duration-1000">
           EXPLORE THE <span class="text-blue-600 underline decoration-blue-500/30">ELITE</span> <br/>
           <span class="text-slate-400">LEARNING</span> EXPERIENCE
        </h1>
        <p class="max-w-2xl text-xl text-slate-400 mb-12 font-medium tracking-wide animate-in slide-in-from-bottom-10 fade-in duration-1000 delay-200">
           Elevate your skills with our industry-leading LMS platform. Join over <span class="text-white font-bold">100k+</span> students worldwide mastering their future today.
        </p>
        <div class="flex flex-wrap gap-6 justify-center animate-in slide-in-from-bottom-10 fade-in duration-1000 delay-300">
           <router-link to="/courses" class="bg-blue-600 hover:bg-white hover:text-blue-900 text-white px-10 py-5 rounded-sm font-black text-lg tracking-widest uppercase transition-all shadow-2xl shadow-blue-500/20 active:scale-95">Start Learning</router-link>
           <button class="bg-white/10 hover:bg-white/20 text-white px-10 py-5 rounded-sm font-black text-lg tracking-widest uppercase transition-all backdrop-blur active:scale-95">Instructors</button>
        </div>
      </div>
    </section>

    <!-- Features -->
    <section class="py-24 bg-white">
      <div class="max-w-7xl mx-auto px-6 grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 px-6">
        <div v-for="f in features" :key="f.title" class="p-10 bg-slate-50 border border-slate-100 rounded-2xl hover:bg-blue-600 hover:text-white transition-all transform hover:-translate-y-2 group shadow-xl shadow-slate-200/50">
           <component :is="f.icon" size="48" class="text-blue-600 group-hover:text-white mb-6 transition-colors duration-300" />
           <h3 class="text-xl font-bold mb-4 tracking-tight uppercase italic">{{ f.title }}</h3>
           <p class="font-medium opacity-80 leading-relaxed">{{ f.desc }}</p>
        </div>
      </div>
    </section>

    <!-- Course List -->
    <section class="py-24 bg-slate-50">
        <div class="max-w-7xl mx-auto px-6 text-center mb-16">
           <h2 class="text-4xl md:text-5xl font-black text-slate-900 mb-6 italic tracking-tight italic uppercase">Featured <span class="text-blue-600">Courses</span></h2>
           <p class="text-slate-500 max-w-2xl mx-auto font-medium tracking-wide">Learn from industry experts with our curated list of professional courses designed for your career success.</p>
        </div>
        <div class="max-w-7xl mx-auto px-6 grid grid-cols-1 md:grid-cols-3 gap-8">
            <div v-for="c in courses" :key="c.id" class="bg-white rounded-3xl overflow-hidden shadow-2xl shadow-slate-200/50 border border-slate-100 group transition-all transform hover:-translate-y-2">
                <div class="h-56 bg-slate-200 relative overflow-hidden flex items-center justify-center">
                    <img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80" alt="" class="absolute inset-0 w-full h-full object-cover grayscale brightness-50 group-hover:brightness-100 group-hover:grayscale-0 transition-all duration-700">
                    <div class="bg-white/20 backdrop-blur-md px-4 py-2 rounded-full absolute top-4 left-4 text-xs font-bold text-white uppercase tracking-widest">Web Dev</div>
                </div>
                <div class="p-8">
                    <h3 class="text-xl font-black mb-4 text-slate-900 tracking-tight italic uppercase">{{ c.title }}</h3>
                    <div class="flex items-center gap-3 text-sm text-slate-500 font-bold uppercase mb-6">
                       <User size="16" /> {{ c.instructor }}
                    </div>
                    <div class="flex items-center justify-between mt-auto pt-6 border-t border-slate-100">
                        <div class="flex items-center gap-1 text-slate-900 font-black italic text-xl">
                            {{ c.price }}
                        </div>
                        <div class="flex items-center gap-1.5 text-blue-600 font-bold uppercase text-[10px] tracking-widest">
                            <Star size="14" fill="currentColor" /> {{ c.rating }} ({{ c.students }})
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
  </div>
</template>
