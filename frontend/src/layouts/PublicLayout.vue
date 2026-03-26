<template>
  <div class="min-h-screen bg-slate-50 flex flex-col font-sans">
    <header class="h-20 bg-white border-b border-slate-200 sticky top-0 z-50 shadow-sm flex items-center justify-between px-6 lg:px-20">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 bg-blue-600 rounded-xl flex items-center justify-center font-bold text-white shadow-lg shadow-blue-500/20">A</div>
        <span class="font-black text-2xl tracking-tight text-slate-900 uppercase italic">AI <span class="text-blue-600">LMS</span></span>
      </div>
      
      <nav class="hidden md:flex items-center gap-8 text-sm font-semibold text-slate-600 tracking-wide uppercase">
        <router-link to="/" class="hover:text-blue-600 transition-colors">Home</router-link>
        <router-link to="/courses" class="hover:text-blue-600 transition-colors">Courses</router-link>
        <router-link to="/login" class="px-6 py-2.5 bg-blue-600 text-white rounded-lg shadow-lg shadow-blue-500/30 hover:bg-blue-700 transition-all font-bold">Login</router-link>
      </nav>
    </header>

    <main class="flex-1">
      <slot />
    </main>

    <footer class="bg-slate-900 py-16 text-slate-400 mt-20">
      <div class="max-w-7xl mx-auto px-6 grid grid-cols-1 md:grid-cols-4 gap-12">
        <div class="col-span-2">
           <div class="flex items-center gap-3 mb-6">
            <div class="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center font-bold text-white">A</div>
            <span class="font-bold text-xl text-white tracking-widest uppercase">AI <span class="text-blue-500">LMS</span></span>
          </div>
          <p class="max-w-md mb-8 leading-relaxed">Master your skills with our state-of-the-art Learning Management System powered by AI. Learn anytime, anywhere, at your own pace.</p>
        </div>
        <div>
          <h4 class="text-white font-bold mb-6 text-sm uppercase tracking-widest">Company</h4>
          <ul class="space-y-4 text-sm font-medium">
            <li class="hover:text-white transition-colors cursor-pointer">About Us</li>
            <li class="hover:text-white transition-colors cursor-pointer">Contact</li>
            <li class="hover:text-white transition-colors cursor-pointer">Careers</li>
          </ul>
        </div>
        <div>
          <h4 class="text-white font-bold mb-6 text-sm uppercase tracking-widest">Connect</h4>
          <ul class="space-y-4 text-sm font-medium">
            <li class="hover:text-white transition-colors cursor-pointer">Facebook</li>
            <li class="hover:text-white transition-colors cursor-pointer">Twitter</li>
            <li class="hover:text-white transition-colors cursor-pointer">LinkedIn</li>
          </ul>
        </div>
      </div>
    </footer>
  </div>
</template>
