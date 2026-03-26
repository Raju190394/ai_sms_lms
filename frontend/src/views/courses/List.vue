<script setup>
import { ref, onMounted } from 'vue'
import axios from 'axios'
import { Search, User, Star, Clock, Heart } from 'lucide-vue-next'

const courses = ref([])
const filters = ref({
    search: '',
    category_id: null
})

const fetchCourses = async () => {
    try {
        const { data } = await axios.get('/api/v1/courses', { params: filters.value })
        courses.value = data.data
    } catch (e) {
        console.error(e)
    }
}

onMounted(() => {
    // Fill with dummy data for now to show UI
    courses.value = [
        { id: 1, title: 'Fullstack Laravel & Vue.js', instructor: { name: 'Sagar' }, price: '$49.99', rating: 4.8, slug: 'fullstack-laravel-vue' },
        { id: 2, title: 'Machine Learning Masterclass', instructor: { name: 'Niti' }, price: 'Free', rating: 4.9, slug: 'ml-masterclass' },
        { id: 3, title: 'Advanced React Native', instructor: { name: 'Rahul' }, price: '$79.99', rating: 4.7, slug: 'adv-react-native' }
    ]
})
</script>

<template>
  <div class="bg-white min-h-screen">
      <!-- Search Banner -->
      <section class="bg-primary-900 py-20 px-6 text-center text-white relative overflow-hidden group">
          <div class="absolute inset-0 bg-blue-600/10 blur-3xl animate-pulse"></div>
          <div class="max-w-4xl mx-auto relative z-10">
              <h1 class="text-4xl md:text-6xl font-black italic uppercase tracking-tighter mb-8 italic">Find Your <span class="text-blue-500 underline underline-offset-8">Next</span> Level</h1>
              <div class="relative max-w-2xl mx-auto">
                   <Search class="absolute left-6 top-1/2 -translate-y-1/2 text-slate-400" size="20" />
                   <input 
                     v-model="filters.search"
                     @input="fetchCourses"
                     type="text" 
                     placeholder="Search for courses, skills, or instructors..."
                     class="w-full bg-white/10 border-2 border-white/20 rounded-full py-5 pl-16 pr-8 text-lg font-medium text-white placeholder:text-slate-400 focus:bg-white focus:text-slate-900 focus:ring-0 transition-all outline-none"
                   >
              </div>
          </div>
      </section>

      <!-- Main Course Grid -->
      <section class="max-w-7xl mx-auto px-6 py-20">
          <div class="flex items-center justify-between mb-12 border-b border-slate-100 pb-8">
              <h2 class="text-3xl font-black text-slate-900 tracking-tight uppercase italic">Browse <span class="text-blue-600">All</span> Courses</h2>
              <div class="flex items-center gap-4 text-xs font-bold uppercase tracking-widest text-slate-500">
                  <span>Sorted by: Newest</span>
                  <div class="h-4 w-px bg-slate-200"></div>
                  <span>Showing {{ courses.length }} results</span>
              </div>
          </div>

          <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-10">
              <router-link 
                v-for="c in courses" 
                :key="c.id" 
                :to="{ name: 'course-detail', params: { slug: c.slug } }"
                class="bg-white rounded-3xl overflow-hidden border border-slate-100 shadow-2xl shadow-slate-200/50 transform transition-all group hover:-translate-y-2"
              >
                  <div class="h-64 bg-slate-200 relative group overflow-hidden">
                      <img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80" alt="" class="absolute inset-0 w-full h-full object-cover grayscale brightness-50 group-hover:grayscale-0 group-hover:brightness-100 transition-all duration-700">
                      <div class="absolute top-4 right-4 flex gap-2">
                        <button class="bg-white/20 backdrop-blur p-2 rounded-full text-white hover:bg-white hover:text-red-500 transition-all active:scale-95 shadow-lg">
                           <Heart size="18" />
                        </button>
                      </div>
                      <div class="bg-blue-600 px-4 py-2 absolute bottom-0 left-0 text-[10px] font-black uppercase text-white tracking-widest italic rounded-tr-2xl">Premium Content</div>
                  </div>
                  <div class="p-8">
                      <h3 class="text-xl font-black mb-4 text-slate-900 tracking-tight uppercase italic group-hover:text-blue-600 transition-colors">{{ c.title }}</h3>
                      <div class="flex items-center gap-3 mb-6 text-slate-500 font-bold uppercase text-[10px] tracking-widest">
                          <User size="14" class="text-blue-500" />
                          <span>{{ c.instructor.name }}</span>
                      </div>
                      <div class="flex flex-wrap gap-4 mb-8">
                         <div class="flex items-center gap-1.5 text-xs font-bold text-slate-500">
                             <Clock size="14" /> 12h 45m
                         </div>
                         <div class="flex items-center gap-1.5 text-xs font-bold text-slate-500">
                             <Star size="14" fill="#3b82f6" class="text-blue-600" /> {{ c.rating }}
                         </div>
                      </div>
                      <div class="flex items-center justify-between pt-6 border-t border-slate-100">
                          <span class="text-2xl font-black text-slate-900 italic tracking-tighter">{{ c.price }}</span>
                          <button class="bg-blue-600 group-hover:bg-black text-white px-6 py-2 rounded-lg font-black uppercase text-[10px] tracking-widest transition-all">Enroll Now</button>
                      </div>
                  </div>
              </router-link>
          </div>
      </section>
  </div>
</template>
