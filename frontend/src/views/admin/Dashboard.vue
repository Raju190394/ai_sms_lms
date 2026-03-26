<script setup>
import { ref } from 'vue'
import { Plus, Filter, FileBarChart, Download, Grid, ChevronLeft, ChevronRight, Eye, Edit2, Trash2, Sliders } from 'lucide-vue-next'

const pages = ref([
  { id: 1, title: 'Homepage', date: '-', tags: [{ name: 'new', color: 'bg-emerald-500 text-white' }, { name: 'special', color: 'bg-emerald-500 text-white' }], star: false, created_at: '2022-02-17 00:51:01', updated_at: '2022-06-25 14:30:21' },
  { id: 2, title: 'Blog', date: '2022-06-25', tags: [{ name: 'new', color: 'bg-emerald-500 text-white' }], star: true, created_at: '2022-06-25 14:30:33', updated_at: '2022-06-25 14:30:33', selected: true },
  { id: 3, title: 'About us', date: '2022-06-25', tags: [], star: true, created_at: '2022-06-25 14:36:58', updated_at: '2022-06-25 14:37:40' },
  { id: 4, title: 'Contact', date: '2022-06-25', tags: [{ name: 'code', color: 'bg-emerald-500 text-white' }, { name: 'special', color: 'bg-emerald-500 text-white' }], star: true, created_at: '2022-06-25 14:37:12', updated_at: '2022-06-25 14:39:16' },
  { id: 5, title: 'Cases', date: '-', tags: [], star: false, created_at: '2022-06-25 14:37:22', updated_at: '2022-06-25 14:37:36' },
  { id: 6, title: 'Clients', date: '2022-06-25', tags: [{ name: 'special', color: 'bg-emerald-500 text-white' }], star: false, created_at: '2022-06-25 14:37:28', updated_at: '2022-06-25 14:37:28', selected: true }
])
</script>

<template>
  <div>
    <!-- Header -->
    <div class="flex items-center justify-between mb-8 pb-4 border-b border-slate-200">
      <div>
        <h2 class="text-2xl font-bold text-slate-900 leading-tight">Page <span class="text-slate-400 font-medium">List</span></h2>
        <div class="flex items-center gap-2 mt-2 text-sm text-slate-500">
          <a href="#" class="hover:text-blue-600 flex items-center gap-1"><Grid size="14" /> Home</a>
          <ChevronRight size="12" />
          <span>Pages</span>
        </div>
      </div>
    </div>

    <!-- Actions Bar -->
    <div class="bg-white p-4 rounded-xl border border-slate-200 shadow-sm mb-6 flex items-center justify-between gap-4">
      <div class="flex items-center gap-3">
        <button class="bg-emerald-500 hover:bg-emerald-600 text-white px-4 py-2 rounded-md flex items-center gap-2 font-medium transition-all shadow-md shadow-emerald-500/20">
          <Plus size="18" /> New
        </button>
        <div class="relative group">
          <button class="bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded-md flex items-center gap-2 font-medium transition-all shadow-md shadow-blue-500/20">
            2 Items selected <ChevronDown size="14" />
          </button>
        </div>
        <button class="bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded-md flex items-center gap-2 font-medium transition-all shadow-md shadow-blue-500/20">
          <Filter size="18" /> Filter
        </button>
        <button class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md flex items-center gap-2 font-medium transition-all shadow-md shadow-red-500/20">
          <FileBarChart size="18" /> Report
        </button>
      </div>

      <div class="flex items-center gap-3">
        <button class="bg-blue-400 hover:bg-blue-500 text-white px-4 py-2 rounded-md flex items-center gap-2 font-medium transition-all">
          <Download size="18" /> Export
        </button>
        <div class="bg-blue-500 rounded-md p-1 flex items-center gap-1 shadow-md shadow-blue-500/20">
          <button class="bg-white/10 hover:bg-white/20 p-1.5 rounded text-white transition-colors">
            <Layout size="18" />
          </button>
          <button class="bg-white/10 hover:bg-white/20 p-1.5 rounded text-white transition-colors">
            <Grid size="18" />
          </button>
        </div>
      </div>
    </div>

    <!-- Table -->
    <div class="bg-white rounded-2xl border border-slate-200 shadow-xl overflow-hidden ring-1 ring-slate-100">
      <div class="overflow-x-auto overflow-y-auto max-h-[600px] scrollbar-thin scrollbar-thumb-slate-200 scrollbar-track-transparent">
        <table class="w-full text-left text-sm border-collapse">
          <thead class="bg-slate-50/80 backdrop-blur sticky top-0 z-10 border-b border-slate-100 uppercase tracking-wider text-slate-500 font-bold">
            <tr>
              <th class="px-6 py-4 w-12"><input type="checkbox" class="rounded border-slate-300 text-blue-600 focus:ring-blue-500"></th>
              <th class="px-6 py-4 font-bold">ID <span class="ml-1 text-slate-300">↕</span></th>
              <th class="px-6 py-4 font-bold">Title</th>
              <th class="px-6 py-4 font-bold">Date <span class="ml-1 text-blue-500">▼</span></th>
              <th class="px-6 py-4 font-bold">Tags</th>
              <th class="px-6 py-4 font-bold">Star</th>
              <th class="px-6 py-4 font-bold">Created at</th>
              <th class="px-6 py-4 font-bold">Updated at</th>
              <th class="px-6 py-4 font-bold text-center">Action</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-slate-100">
            <tr 
              v-for="page in pages" 
              :key="page.id" 
              class="hover:bg-slate-50/80 group transition-all duration-300 items-center justify-center p-3"
              :class="{ 'bg-yellow-50/60': page.selected }"
            >
              <td class="px-6 py-4"><input type="checkbox" :checked="page.selected" class="rounded border-slate-300 text-blue-600 focus:ring-blue-500"></td>
              <td class="px-6 py-4 font-medium text-slate-900">{{ page.id }}</td>
              <td class="px-6 py-4 font-semibold text-slate-800">{{ page.title }}</td>
              <td class="px-6 py-4 text-slate-500 font-mono text-xs">{{ page.date }}</td>
              <td class="px-6 py-4">
                <div class="flex flex-wrap gap-1.5">
                  <span 
                    v-for="tag in page.tags" 
                    :key="tag.name"
                    class="px-2 py-0.5 text-[10px] font-bold uppercase rounded-md tracking-wider shadow-sm transition-transform hover:scale-105"
                    :class="tag.color"
                  >
                    {{ tag.name }}
                  </span>
                </div>
              </td>
              <td class="px-6 py-4">
                <button :class="page.star ? 'text-blue-500' : 'text-slate-200'" class="hover:scale-110 transition-transform">
                  ★
                </button>
              </td>
              <td class="px-6 py-4 text-slate-500 font-mono text-xs">{{ page.created_at }}</td>
              <td class="px-6 py-4 text-slate-500 font-mono text-xs">{{ page.updated_at }}</td>
              <td class="px-6 py-4">
                <div class="flex items-center justify-center gap-3">
                  <button class="p-1.5 hover:bg-white hover:shadow-md hover:text-blue-600 rounded-lg text-slate-400 transition-all active:scale-90" title="Edit">
                    <Edit2 size="16" />
                  </button>
                  <button class="p-1.5 hover:bg-white hover:shadow-md hover:text-emerald-600 rounded-lg text-slate-400 transition-all active:scale-90" title="View">
                    <Eye size="16" />
                  </button>
                  <button class="p-1.5 hover:bg-white hover:shadow-md hover:text-rose-600 rounded-lg text-slate-400 transition-all active:scale-90" title="Delete">
                    <Trash2 size="16" />
                  </button>
                  <button class="p-1.5 hover:bg-white hover:shadow-md hover:text-indigo-600 rounded-lg text-slate-400 transition-all active:scale-90" title="Manage">
                    <Sliders size="16" />
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
      
      <!-- Footer Info -->
      <div class="px-8 py-4 bg-slate-50 border-t border-slate-100 flex items-center justify-between text-xs font-bold text-slate-500 uppercase tracking-wider">
        <div>Showing 1 to 6 of 6 entries</div>
        <div class="flex items-center gap-6">
          <div class="flex items-center gap-2">
            Show 
            <select class="bg-white border border-slate-200 rounded px-2 py-1 outline-none focus:ring-1 focus:ring-blue-500">
              <option>20</option>
            </select>
            entries
          </div>
          <div class="flex items-center gap-1.5">
            <button class="p-1.5 hover:bg-white rounded border border-slate-200 disabled:opacity-50 transition-all" disabled>
              <ChevronLeft size="14" />
            </button>
            <button class="px-2.5 py-1 bg-blue-600 text-white rounded font-bold shadow-md shadow-blue-500/20">1</button>
            <button class="p-1.5 hover:bg-white rounded border border-slate-200 transition-all">
              <ChevronRight size="14" />
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.scrollbar-thin::-webkit-scrollbar {
  width: 6px;
  height: 6px;
}
.scrollbar-thin::-webkit-scrollbar-thumb {
  background: #cbd5e1;
  border-radius: 10px;
}
.scrollbar-thin::-webkit-scrollbar-track {
  background: transparent;
}
</style>
