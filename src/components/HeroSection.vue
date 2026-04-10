<template>
  <section class="relative min-h-screen flex items-center overflow-hidden">
    <div class="absolute inset-0">
      <img
        src="https://images.pexels.com/photos/276517/pexels-photo-276517.jpeg?auto=compress&cs=tinysrgb&w=1920"
        alt="Hero bicycle"
        class="w-full h-full object-cover"
      />
      <div class="absolute inset-0 bg-gradient-to-r from-gray-950/85 via-gray-900/60 to-transparent"></div>
    </div>

    <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-20 pb-16">
      <div class="max-w-2xl">
        <div class="inline-flex items-center gap-2 bg-white/10 backdrop-blur-sm border border-white/20 text-white/90 text-sm font-medium px-4 py-2 rounded-full mb-6">
          <span class="w-2 h-2 rounded-full bg-accent-400 animate-pulse"></span>
          New 2024 Collection Available
        </div>

        <h1 class="font-display text-5xl sm:text-6xl lg:text-7xl font-extrabold text-white leading-[1.05] mb-6">
          Ride Beyond<br />
          <span class="text-transparent bg-clip-text bg-gradient-to-r from-brand-300 to-accent-400">Your Limits</span>
        </h1>

        <p class="text-lg sm:text-xl text-white/75 leading-relaxed mb-10 max-w-xl">
          Premium bicycles engineered for performance, built for adventure. From mountain trails to city streets — find your perfect ride.
        </p>

        <div class="flex flex-wrap gap-4">
          <a
            href="#featured"
            class="inline-flex items-center gap-2 bg-brand-600 hover:bg-brand-500 text-white font-semibold px-8 py-4 rounded-full text-base transition-all duration-200 hover:shadow-2xl hover:shadow-brand-600/40 hover:-translate-y-0.5"
          >
            Explore Bikes
            <ArrowRight class="w-5 h-5" />
          </a>
          <a
            href="#categories"
            class="inline-flex items-center gap-2 bg-white/10 hover:bg-white/20 backdrop-blur-sm border border-white/30 text-white font-semibold px-8 py-4 rounded-full text-base transition-all duration-200"
          >
            View Categories
          </a>
        </div>

        <div class="flex items-center gap-8 mt-14 pt-8 border-t border-white/15">
          <div v-for="stat in stats" :key="stat.label" class="text-center">
            <div class="font-display text-3xl font-bold text-white">{{ stat.value }}</div>
            <div class="text-sm text-white/60 mt-0.5">{{ stat.label }}</div>
          </div>
        </div>
      </div>
    </div>

    <div class="absolute bottom-8 left-1/2 -translate-x-1/2 animate-bounce">
      <ChevronDown class="w-6 h-6 text-white/50" />
    </div>
  </section>
</template>

<script setup lang="ts">
import { ArrowRight, ChevronDown } from 'lucide-vue-next';

const stats = [
  { value: '500+', label: 'Bike Models' },
  { value: '12K+', label: 'Happy Riders' },
  { value: '4.9★', label: 'Avg Rating' },
  { value: 'Free', label: 'Shipping' },
];
</script>
