<template>
  <section id="featured" class="py-24 bg-gray-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="text-center mb-14">
        <span class="text-brand-600 font-semibold text-sm uppercase tracking-widest">Our Collection</span>
        <h2 class="font-display text-4xl sm:text-5xl font-bold text-gray-900 mt-2 mb-4">Featured Bikes</h2>
        <p class="text-gray-500 text-lg max-w-xl mx-auto">Handpicked for performance, comfort and style. Each bike tested and approved by our experts.</p>
      </div>

      <div class="flex flex-wrap justify-center gap-2 mb-10">
        <button
          v-for="cat in categories"
          :key="cat"
          @click="activeCategory = cat"
          class="px-5 py-2 rounded-full text-sm font-medium transition-all duration-200"
          :class="activeCategory === cat
            ? 'bg-brand-600 text-white shadow-md shadow-brand-600/25'
            : 'bg-white text-gray-600 border border-gray-200 hover:border-brand-300 hover:text-brand-600'"
        >{{ cat }}</button>
      </div>

      <div v-if="loading" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
        <div v-for="n in 8" :key="n" class="bg-white rounded-2xl overflow-hidden animate-pulse">
          <div class="bg-gray-200 h-52"></div>
          <div class="p-5 space-y-3">
            <div class="h-4 bg-gray-200 rounded w-3/4"></div>
            <div class="h-3 bg-gray-200 rounded w-1/2"></div>
            <div class="h-6 bg-gray-200 rounded w-1/3"></div>
          </div>
        </div>
      </div>

      <div v-else class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
        <div
          v-for="bike in filteredBikes"
          :key="bike.id"
          class="group bg-white rounded-2xl overflow-hidden shadow-sm hover:shadow-xl transition-all duration-300 hover:-translate-y-1 cursor-pointer"
        >
          <div class="relative overflow-hidden h-52">
            <img
              :src="bike.image_url"
              :alt="bike.name"
              class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-105"
            />
            <div v-if="bike.badge" class="absolute top-3 left-3">
              <span
                class="text-xs font-bold px-2.5 py-1 rounded-full"
                :class="bike.badge === 'New' ? 'bg-brand-500 text-white' : bike.badge === 'Sale' ? 'bg-red-500 text-white' : 'bg-accent-500 text-white'"
              >{{ bike.badge }}</span>
            </div>
            <button class="absolute top-3 right-3 w-8 h-8 bg-white/90 hover:bg-white rounded-full flex items-center justify-center transition-all opacity-0 group-hover:opacity-100 hover:scale-110">
              <Heart class="w-4 h-4 text-gray-600" />
            </button>
          </div>

          <div class="p-5">
            <div class="flex items-center gap-1 mb-1.5">
              <span class="text-xs text-brand-600 font-semibold uppercase tracking-wide">{{ bike.category }}</span>
            </div>
            <h3 class="font-semibold text-gray-900 text-base leading-snug mb-2 group-hover:text-brand-600 transition-colors">{{ bike.name }}</h3>
            <div class="flex items-center gap-1.5 mb-3">
              <div class="flex items-center gap-0.5">
                <Star v-for="i in 5" :key="i" class="w-3.5 h-3.5" :class="i <= Math.round(bike.rating) ? 'text-amber-400 fill-amber-400' : 'text-gray-300'" />
              </div>
              <span class="text-xs text-gray-500">({{ bike.review_count }})</span>
            </div>
            <div class="flex items-center justify-between">
              <div class="flex items-baseline gap-2">
                <span class="font-display text-xl font-bold text-gray-900">${{ bike.price.toLocaleString() }}</span>
                <span v-if="bike.original_price" class="text-sm text-gray-400 line-through">${{ bike.original_price.toLocaleString() }}</span>
              </div>
              <button
                class="w-9 h-9 bg-brand-600 hover:bg-brand-700 text-white rounded-full flex items-center justify-center transition-all hover:shadow-lg hover:shadow-brand-600/30"
                :disabled="!bike.in_stock"
              >
                <ShoppingCart class="w-4 h-4" />
              </button>
            </div>
            <div v-if="!bike.in_stock" class="text-xs text-red-500 font-medium mt-2">Out of stock</div>
          </div>
        </div>
      </div>

      <div class="text-center mt-12">
        <a
          href="#"
          class="inline-flex items-center gap-2 border-2 border-brand-600 text-brand-600 hover:bg-brand-600 hover:text-white font-semibold px-8 py-3.5 rounded-full transition-all duration-200"
        >
          View All Bikes
          <ArrowRight class="w-4 h-4" />
        </a>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue';
import { Heart, Star, ShoppingCart, ArrowRight } from 'lucide-vue-next';
import { supabase } from '../lib/supabase';
import type { Bike, BikeCategory } from '../types/bike';

const bikes = ref<Bike[]>([]);
const loading = ref(true);
const activeCategory = ref<BikeCategory>('All');

const categories: BikeCategory[] = ['All', 'Mountain', 'Road', 'Electric', 'Urban', 'Kids'];

const filteredBikes = computed(() => {
  if (activeCategory.value === 'All') return bikes.value;
  return bikes.value.filter(b => b.category === activeCategory.value);
});

onMounted(async () => {
  const { data } = await supabase.from('bikes').select('*').order('created_at', { ascending: false });
  if (data) bikes.value = data as Bike[];
  loading.value = false;
});
</script>
