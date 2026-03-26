<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { useRoute } from 'vue-router'
import { Play, CheckCircle, ChevronLeft, ChevronRight, Menu, HelpCircle, ArrowRight } from 'lucide-vue-next'
import videojs from 'video.js'
import 'video.js/dist/video-js.css'

const route = useRoute()
const videoPlayer = ref(null)
const playerInstance = ref(null)
const sidebarOpen = ref(true)

const course = ref({
    title: 'Fullstack Laravel & Vue.js Masterclass',
    lessons: [
        { id: 1, title: 'Introduction', duration: '12:45', completed: true, videoUrl: 'https://vjs.zencdn.net/v/oceans.mp4' },
        { id: 2, title: 'Auth with Sanctum', duration: '45:10', completed: false, videoUrl: 'https://vjs.zencdn.net/v/oceans.mp4' },
        { id: 3, title: 'Vue Storefront', duration: '30:22', completed: false, videoUrl: 'https://vjs.zencdn.net/v/oceans.mp4' }
    ]
})

const activeLesson = ref(course.value.lessons[0])

const switchLesson = (lesson) => {
    activeLesson.value = lesson
    if (playerInstance.value) {
        playerInstance.value.src({ type: 'video/mp4', src: lesson.videoUrl })
    }
}

onMounted(() => {
    if (videoPlayer.value) {
        playerInstance.value = videojs(videoPlayer.value, {
            autoplay: false,
            controls: true,
            responsive: true,
            fluid: true,
            sources: [{ src: activeLesson.value.videoUrl, type: 'video/mp4' }]
        })

        playerInstance.value.on('timeupdate', () => {
            const currentTime = Math.floor(playerInstance.value.currentTime())
            // Save progress to API every 10 seconds or on pause/exit
        })
    }
})

onUnmounted(() => {
    if (playerInstance.value) {
        playerInstance.value.dispose()
    }
})
</script>

<template>
  <div class="h-screen bg-slate-900 flex font-sans overflow-hidden">
      <!-- Lesson Sidebar -->
      <aside 
        class="bg-[#1c2834] w-80 flex-shrink-0 transition-all duration-300 transform flex flex-col border-r border-white/5"
        :class="{ '-translate-x-full': !sidebarOpen, 'w-0': !sidebarOpen }"
      >
          <div class="p-8 border-b border-white/10 flex items-center justify-between">
              <h2 class="text-xs font-black text-blue-400 uppercase tracking-[0.3em] mb-1">Course Content</h2>
              <button @click="sidebarOpen = false" class="text-slate-400 hover:text-white transition-colors">
                  <ChevronLeft size="18" />
              </button>
          </div>
          <div class="flex-1 overflow-y-auto scrollbar-thin scrollbar-thumb-white/10">
              <div 
                v-for="(l, index) in course.lessons" 
                :key="l.id"
                @click="switchLesson(l)"
                class="p-6 transition-all border-b border-white/5 group cursor-pointer"
                :class="activeLesson.id === l.id ? 'bg-blue-600/20 border-l-4 border-blue-600' : 'hover:bg-white/5'"
              >
                  <div class="flex items-start gap-4">
                      <div 
                        class="w-10 h-10 rounded-xl flex items-center justify-center font-bold text-xs shadow-lg transition-transform group-active:scale-95"
                        :class="l.completed ? 'bg-emerald-500 text-white' : 'bg-white/10 text-slate-400'"
                      >
                          <CheckCircle v-if="l.completed" size="18" />
                          <span v-else>{{ index + 1 }}</span>
                      </div>
                      <div class="flex-1 min-w-0">
                          <p 
                            class="font-black tracking-tight uppercase italic leading-tight truncate mb-2"
                            :class="activeLesson.id === l.id ? 'text-blue-400' : 'text-slate-300 group-hover:text-white'"
                          >
                            {{ l.title }}
                          </p>
                          <p class="text-[10px] font-bold text-slate-500 uppercase tracking-widest">{{ l.duration }} Min</p>
                      </div>
                  </div>
              </div>
          </div>
      </aside>

      <!-- Video Panel -->
      <main class="flex-1 flex flex-col min-w-0 bg-[#0f172a]">
          <!-- Top Bar -->
          <header class="h-20 bg-white/5 backdrop-blur items-center px-8 flex justify-between border-b border-white/5">
              <div class="flex items-center gap-6 overflow-hidden">
                  <button v-if="!sidebarOpen" @click="sidebarOpen = true" class="p-2.5 bg-white/10 rounded-xl text-white hover:bg-blue-600 transition-all">
                      <Menu size="20" />
                  </button>
                  <div class="flex items-baseline gap-4 whitespace-nowrap overflow-hidden">
                       <h1 class="text-lg font-black text-white italic tracking-tighter uppercase truncate leading-none leading-none">{{ course.title }}</h1>
                       <span class="text-[10px] font-black text-blue-400 uppercase tracking-widest hidden md:inline">• Module 3: Advanced Auth</span>
                  </div>
              </div>
              <div class="flex items-center gap-6">
                   <button class="flex items-center gap-2 text-[10px] font-black text-slate-400 uppercase tracking-widest hover:text-white transition-colors">
                       <HelpCircle size="16" /> Get Help
                   </button>
                   <router-link to="/dashboard" class="p-2.5 bg-white/10 rounded-xl text-white hover:bg-red-500 transition-all shadow-xl group">
                       <ArrowRight size="20" class="group-hover:translate-x-1 transition-transform" />
                   </router-link>
              </div>
          </header>

          <!-- Player -->
          <div class="flex-1 p-8 lg:p-20 flex flex-col items-center justify-center overflow-y-auto">
              <div class="max-w-6xl w-full">
                  <div class="rounded-3xl overflow-hidden shadow-[0_50px_100px_rgba(0,0,0,0.5)] border border-white/5 bg-black ring-1 ring-white/10 group relative">
                       <video ref="videoPlayer" class="video-js vjs-big-play-centered vjs-theme-city"></video>
                  </div>

                  <!-- Footer -->
                  <div class="mt-12 flex items-center justify-between">
                      <div class="flex items-center gap-8">
                           <button class="bg-white/5 hover:bg-white/10 text-white px-8 py-3 rounded-xl font-black text-[10px] uppercase tracking-widest transition-all active:scale-95 flex items-center gap-3 border border-white/5 italic">
                               <ChevronLeft size="16" /> Previous
                           </button>
                           <h3 class="text-xl font-black text-white italic tracking-tighter uppercase truncate leading-none">Lesson: <span class="text-blue-500 leading-none leading-none">{{ activeLesson.title }}</span></h3>
                      </div>
                      <button class="bg-blue-600 hover:bg-black text-white px-10 py-3 rounded-xl font-black text-[10px] uppercase tracking-widest transition-all shadow-2xl shadow-blue-500/20 active:scale-95 flex items-center gap-3 italic group">
                           Next Lesson <ChevronRight size="16" class="group-hover:translate-x-1 transition-transform" />
                      </button>
                  </div>
              </div>
          </div>
      </main>
  </div>
</template>

<style>
.vjs-theme-city .vjs-big-play-button {
  background-color: #2563eb !important;
  border-radius: 50% !important;
  width: 80px !important;
  height: 80px !important;
  line-height: 80px !important;
  border: none !important;
  box-shadow: 0 20px 50px rgba(37, 99, 235, 0.4) !important;
}
.vjs-control-bar {
  background: rgba(15, 23, 42, 0.8) !important;
  backdrop-filter: blur(10px) !important;
  border-radius: 20px !important;
  margin: 10px !important;
  width: calc(100% - 20px) !important;
}
</style>
