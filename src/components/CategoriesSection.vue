<template>
  <section id="categories" class="py-24 bg-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="text-center mb-14">
        <span class="text-brand-600 font-semibold text-sm uppercase tracking-widest">Browse By Type</span>
        <h2 class="font-display text-4xl sm:text-5xl font-bold text-gray-900 mt-2 mb-4">Find Your Ride</h2>
        <p class="text-gray-500 text-lg max-w-xl mx-auto">Every terrain, every lifestyle. Find the category that matches your passion.</p>
      </div>

      <div class="grid grid-cols-2 lg:grid-cols-3 gap-4 lg:gap-6">
        <a
          v-for="cat in categoryCards"
          :key="cat.title"
          href="#featured"
          class="group relative rounded-2xl overflow-hidden cursor-pointer"
          :class="cat.large ? 'col-span-2 lg:col-span-1 row-span-2' : ''"
        >
          <div
            class="relative overflow-hidden"
            :class="cat.large ? 'h-80 lg:h-full min-h-[400px]' : 'h-48 lg:h-56'"
          >
            <img
              :src="cat.image"
              :alt="cat.title"
              class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-110"
            />
            <div class="absolute inset-0 bg-gradient-to-t from-gray-900/80 via-gray-900/20 to-transparent"></div>
            <div class="absolute bottom-0 left-0 right-0 p-5 lg:p-6">
              <div class="flex items-center gap-2 mb-1">
                <component :is="cat.icon" class="w-5 h-5 text-white/80" />
                <span class="text-white/70 text-xs font-medium uppercase tracking-wide">{{ cat.count }} bikes</span>
              </div>
              <h3 class="font-display text-xl lg:text-2xl font-bold text-white">{{ cat.title }}</h3>
              <p class="text-white/70 text-sm mt-1 line-clamp-2">{{ cat.description }}</p>
              <div class="mt-3 inline-flex items-center gap-1.5 text-brand-300 text-sm font-medium group-hover:gap-3 transition-all">
                Explore <ArrowRight class="w-4 h-4" />
              </div>
            </div>
          </div>
        </a>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { Mountain, Zap, MapPin, TreePine, Users, ArrowRight } from 'lucide-vue-next';

const categoryCards = [
  {
    title: 'Mountain Bikes',
    description: 'Conquer any trail with powerful suspension and rugged build quality.',
    count: 48,
    image: 'https://images.pexels.com/photos/100582/pexels-photo-100582.jpeg?auto=compress&cs=tinysrgb&w=800',
    icon: Mountain,
    large: true,
  },
  {
    title: 'Road Bikes',
    description: 'Speed and aerodynamics for the open road.',
    count: 36,
    image: 'https://images.pexels.com/photos/1208777/pexels-photo-1208777.jpeg?auto=compress&cs=tinysrgb&w=800',
    icon: MapPin,
    large: false,
  },
  {
    title: 'Electric Bikes',
    description: 'Effortless riding with powerful electric assist.',
    count: 24,
    image: 'https://images.pexels.com/photos/8294603/pexels-photo-8294603.jpeg?auto=compress&cs=tinysrgb&w=800',
    icon: Zap,
    large: false,
  },
  {
    title: 'Urban & City',
    description: 'Designed for daily commutes and city adventures.',
    count: 42,
    image: 'https://images.pexels.com/photos/3608311/pexels-photo-3608311.jpeg?auto=compress&cs=tinysrgb&w=800',
    icon: TreePine,
    large: false,
  },
  {
    title: "Kids' Bikes",
    description: "Safe, fun, and durable bikes for young riders.",
    count: 18,
    image: 'https://images.pexels.com/photos/1149601/pexels-photo-1149601.jpeg?auto=compress&cs=tinysrgb&w=800',
    icon: Users,
    large: false,
  },
];
</script>
