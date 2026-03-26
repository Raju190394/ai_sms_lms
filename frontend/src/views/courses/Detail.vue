<script setup>
import { ref } from 'vue'
import { Play, Clock, Star, Users, CheckCircle, ChevronRight, Share2, Heart, Lock, User, MessageCircle } from 'lucide-vue-next'

const course = ref({
    title: 'Fullstack Laravel & Vue.js Masterclass',
    description: 'Learn how to build industry-level applications from scratch using the most popular PHP and JS frameworks.',
    instructor: 'Sagar Verma',
    price: '$49.99',
    rating: 4.8,
    students: 1250,
    lessons: [
        { id: 1, title: 'Introduction to CMS', duration: '12:45', free: true },
        { id: 2, title: 'Setting up Laravel Auth', duration: '45:10', free: false },
        { id: 3, title: 'Vue.js Basics', duration: '30:22', free: false }
    ],
    reviews: [
        { id: 1, user: 'Rahul', comment: 'Amazing course, very deep explanation.', rating: 5 },
        { id: 2, user: 'Amit', comment: 'Loved the clean architecture section.', rating: 4 }
    ]
})
</script>

<template>
  <div class="bg-slate-50 min-h-screen font-sans">
      <!-- Course Header -->
      <section class="bg-primary-900 py-32 px-6 relative overflow-hidden group">
          <div class="absolute inset-0 bg-blue-600/10 blur-3xl animate-pulse"></div>
          <div class="max-w-7xl mx-auto grid grid-cols-1 lg:grid-cols-2 gap-20 items-center relative z-10">
              <div class="animate-in slide-in-from-left-10 duration-1000">
                  <div class="flex items-center gap-3 mb-8">
                      <div class="px-4 py-1.5 bg-blue-600 text-white rounded-full text-[10px] font-black uppercase tracking-widest shadow-lg shadow-blue-500/20">Bestseller</div>
                      <div class="flex items-center gap-1.5 text-blue-400 font-bold uppercase text-[10px] tracking-widest italic">
                          <Star size="14" fill="currentColor" /> {{ course.rating }} ({{ course.students }} Students)
                      </div>
                  </div>
                  <h1 class="text-4xl md:text-7xl font-black text-white italic tracking-tighter uppercase leading-none mb-10 leading-none">{{ course.title }}</h1>
                  <p class="text-xl text-slate-400 mb-12 max-w-2xl font-medium tracking-wide leading-relaxed">{{ course.description }}</p>
                  
                  <div class="flex flex-wrap items-center gap-10 border-t border-white/10 pt-10">
                      <div class="flex items-center gap-4 group cursor-pointer">
                          <div class="w-14 h-14 bg-white/10 rounded-2xl flex items-center justify-center text-white border border-white/20 group-hover:bg-white group-hover:text-blue-900 transition-all">
                              <User size="24" />
                          </div>
                          <div>
                              <span class="text-[10px] font-black uppercase text-blue-400 tracking-widest block mb-1">Created By</span>
                              <span class="text-lg font-black text-white uppercase italic">{{ course.instructor }}</span>
                          </div>
                      </div>
                      <div class="flex items-center gap-4 group cursor-pointer">
                          <div class="w-14 h-14 bg-white/10 rounded-2xl flex items-center justify-center text-white border border-white/20 group-hover:bg-white group-hover:text-amber-500 transition-all">
                              <Clock size="24" />
                          </div>
                          <div>
                              <span class="text-[10px] font-black uppercase text-blue-400 tracking-widest block mb-1">Total Duration</span>
                              <span class="text-lg font-black text-white uppercase italic">24h 45m</span>
                          </div>
                      </div>
                  </div>
              </div>

              <div class="relative group animate-in zoom-in-95 duration-1000 delay-200">
                  <div class="bg-white rounded-[2.5rem] shadow-[0_50px_100px_rgba(0,0,0,0.5)] overflow-hidden border border-white/10 ring-1 ring-slate-100/10">
                      <img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80" alt="" class="w-full h-80 object-cover grayscale brightness-50 group-hover:grayscale-0 group-hover:brightness-100 transition-all duration-1000">
                      <div class="p-12 text-center text-slate-900">
                          <div class="flex items-center justify-center gap-4 mb-10">
                              <span class="text-5xl font-black italic tracking-tighter text-slate-900 leading-none leading-none">{{ course.price }}</span>
                              <span class="text-lg text-slate-400 font-bold line-through uppercase tracking-widest">$199.99</span>
                          </div>
                          <button class="w-full bg-blue-600 text-white py-6 rounded-2xl font-black text-sm uppercase tracking-[0.2em] shadow-2xl shadow-blue-500/30 hover:bg-black transition-all active:scale-95 mb-6 flex items-center justify-center gap-3 group">
                              Enroll Now <ChevronRight size="20" class="group-hover:translate-x-1 transition-transform" />
                          </button>
                          <p class="text-[10px] font-black text-slate-400 uppercase tracking-widest italic underline decoration-blue-500/10">30-Day Money-Back Guarantee</p>
                      </div>
                  </div>
                  <!-- Floating UI Elements -->
                  <div class="absolute -top-10 -right-10 bg-white p-6 rounded-3xl shadow-2xl border border-slate-100 animate-bounce delay-500 group-hover:animate-none group-hover:scale-110 transition-transform">
                      <div class="flex items-center gap-4">
                          <div class="w-12 h-12 bg-emerald-100 rounded-2xl flex items-center justify-center text-emerald-600 shadow-xl">
                              <CheckCircle size="24" />
                          </div>
                          <div>
                              <p class="text-[10px] font-black text-slate-400 uppercase tracking-widest leading-none">Access Level</p>
                              <p class="text-sm font-black text-slate-900 uppercase italic">Lifetime Access</p>
                          </div>
                      </div>
                  </div>
              </div>
          </div>
      </section>

      <!-- Course Body -->
      <section class="max-w-7xl mx-auto px-6 py-32 grid grid-cols-1 lg:grid-cols-3 gap-20">
          <div class="lg:col-span-2 space-y-24">
              <!-- Content -->
              <div>
                  <h3 class="text-3xl font-black text-slate-900 tracking-tighter uppercase italic mb-10 border-b border-slate-100 pb-8">What You'll <span class="text-blue-600 underline">Master</span></h3>
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
                       <div v-for="i in 4" :key="i" class="flex gap-4 p-8 bg-white rounded-3xl border border-slate-100 shadow-xl shadow-slate-200/50 hover:bg-slate-50 transition-all cursor-default">
                           <CheckCircle class="text-emerald-500 flex-shrink-0 mt-1 shadow-lg" size="20" />
                           <p class="text-sm font-bold text-slate-700 leading-relaxed uppercase tracking-wide">Industry-standard clean architecture with Laravel repositories.</p>
                       </div>
                  </div>
              </div>

              <!-- Lessons -->
              <div>
                  <h3 class="text-3xl font-black text-slate-900 tracking-tighter uppercase italic mb-10 border-b border-slate-100 pb-8">Curriculum <span class="text-blue-600">Overview</span></h3>
                  <div class="bg-white rounded-3xl border border-slate-100 overflow-hidden shadow-2xl shadow-slate-200/50 divide-y divide-slate-100">
                      <div v-for="l in course.lessons" :key="l.id" class="p-8 hover:bg-slate-50 transition-all group flex items-center justify-between cursor-pointer active:scale-[0.99] transform">
                          <div class="flex items-center gap-6">
                              <div class="w-14 h-14 bg-slate-900 text-white rounded-2xl flex items-center justify-center shadow-2xl group-hover:bg-blue-600 transition-colors">
                                  <Play v-if="l.free" size="24" class="fill-current" />
                                  <Lock v-else size="24" class="opacity-50" />
                              </div>
                              <div>
                                  <h4 class="text-lg font-black text-slate-900 tracking-tight uppercase italic mb-1 group-hover:text-blue-600 transition-colors">{{ l.title }}</h4>
                                  <p class="text-[10px] font-black text-slate-400 uppercase tracking-widest flex items-center gap-2">
                                      <Clock size="12" /> {{ l.duration }} Min
                                  </p>
                              </div>
                          </div>
                           <button v-if="l.free" class="px-6 py-2 border-2 border-blue-600 text-blue-600 rounded-xl text-[10px] font-black uppercase tracking-[0.2em] hover:bg-blue-600 hover:text-white transition-all shadow-xl shadow-blue-500/10">Preview</button>
                           <Lock v-else size="18" class="text-slate-300 mr-6" />
                      </div>
                  </div>
              </div>
          </div>

          <!-- Sidebar Info -->
          <aside class="space-y-12">
              <div class="bg-white p-10 rounded-[2rem] border border-slate-100 shadow-2xl shadow-slate-200/50 ring-1 ring-slate-50">
                  <h4 class="text-xl font-black text-slate-900 tracking-tighter uppercase italic mb-10 border-b border-slate-100 pb-6 italic">Student <span class="text-blue-600">Love</span></h4>
                  <div class="space-y-10">
                      <div v-for="r in course.reviews" :key="r.id" class="group">
                          <div class="flex items-center gap-4 mb-4">
                              <div class="w-12 h-12 bg-slate-200 rounded-2xl flex items-center justify-center border-2 border-white shadow-xl animate-in fade-in transition-transform group-hover:rotate-6">
                                  <User size="20" class="text-slate-400" />
                              </div>
                              <div>
                                  <p class="text-sm font-black text-slate-900 uppercase italic">{{ r.user }}</p>
                                  <div class="flex text-amber-500">
                                      <Star v-for="i in 5" :key="i" size="10" :fill="i <= r.rating ? 'currentColor' : 'none'" />
                                  </div>
                              </div>
                          </div>
                          <p class="text-xs font-bold text-slate-500 leading-relaxed italic border-l-4 border-blue-600 pl-4 py-1 tracking-wide">"{{ r.comment }}"</p>
                      </div>
                  </div>
              </div>
              
              <div class="bg-primary-900 p-10 rounded-[2rem] text-white shadow-2xl shadow-blue-900/40 relative overflow-hidden group active:scale-95 transition-transform cursor-pointer">
                  <div class="absolute inset-0 bg-blue-600/30 blur-3xl group-hover:bg-blue-600/50 transition-all"></div>
                  <div class="relative z-10 text-center">
                      <MessageCircle size="48" class="mx-auto text-blue-400 mb-8 group-hover:scale-110 transition-transform" />
                      <h3 class="text-xl font-black italic tracking-tighter uppercase mb-4 leading-none italic">HAVE A QUESTION?</h3>
                      <p class="text-[10px] font-black uppercase text-blue-200 tracking-[0.2em] mb-8 leading-none italic opacity-80">Our experts are online (24/7)</p>
                      <button class="w-full bg-white text-primary-900 py-4 rounded-2xl font-black text-xs uppercase tracking-widest shadow-xl group-hover:bg-blue-500 group-hover:text-white transition-all scale-100">Live Chat</button>
                  </div>
              </div>
          </aside>
      </section>
  </div>
</template>
