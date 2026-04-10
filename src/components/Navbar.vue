<template>
  <header
    class="fixed top-0 left-0 right-0 z-50 transition-all duration-300"
    :class="scrolled ? 'bg-white shadow-md' : 'bg-transparent'"
  >
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center justify-between h-16 lg:h-20">
        <div class="flex items-center gap-2">
          <div class="w-8 h-8 bg-brand-600 rounded-lg flex items-center justify-center">
            <Bike class="w-5 h-5 text-white" />
          </div>
          <span
            class="font-display text-xl font-bold tracking-tight transition-colors"
            :class="scrolled ? 'text-gray-900' : 'text-white'"
          >CycleRide</span>
        </div>

        <nav class="hidden lg:flex items-center gap-8">
          <a
            v-for="item in navLinks"
            :key="item.label"
            :href="item.href"
            class="text-sm font-medium transition-colors hover:text-brand-500"
            :class="scrolled ? 'text-gray-600' : 'text-white/90'"
          >{{ item.label }}</a>
        </nav>

        <div class="flex items-center gap-3">
          <button
            class="hidden lg:flex items-center gap-1.5 text-sm font-medium transition-colors"
            :class="scrolled ? 'text-gray-600 hover:text-gray-900' : 'text-white/90 hover:text-white'"
          >
            <Search class="w-4 h-4" />
          </button>
          <button
            class="hidden lg:flex items-center gap-1.5 text-sm font-medium transition-colors relative"
            :class="scrolled ? 'text-gray-600 hover:text-gray-900' : 'text-white/90 hover:text-white'"
          >
            <ShoppingCart class="w-5 h-5" />
            <span class="absolute -top-1.5 -right-1.5 bg-accent-500 text-white text-xs w-4 h-4 rounded-full flex items-center justify-center font-bold">2</span>
          </button>
          <a
            href="#featured"
            class="hidden lg:inline-flex items-center gap-2 bg-brand-600 hover:bg-brand-700 text-white text-sm font-semibold px-5 py-2.5 rounded-full transition-all duration-200 hover:shadow-lg hover:shadow-brand-600/30"
          >
            Shop Now
          </a>
          <button
            class="lg:hidden transition-colors"
            :class="scrolled ? 'text-gray-900' : 'text-white'"
            @click="mobileMenuOpen = !mobileMenuOpen"
          >
            <Menu v-if="!mobileMenuOpen" class="w-6 h-6" />
            <X v-else class="w-6 h-6" />
          </button>
        </div>
      </div>
    </div>

    <div
      v-if="mobileMenuOpen"
      class="lg:hidden bg-white border-t border-gray-100 shadow-lg"
    >
      <div class="max-w-7xl mx-auto px-4 py-4 flex flex-col gap-4">
        <a
          v-for="item in navLinks"
          :key="item.label"
          :href="item.href"
          class="text-gray-700 font-medium hover:text-brand-600 transition-colors py-1"
          @click="mobileMenuOpen = false"
        >{{ item.label }}</a>
        <a
          href="#featured"
          class="inline-flex items-center justify-center bg-brand-600 text-white font-semibold px-5 py-2.5 rounded-full mt-2"
          @click="mobileMenuOpen = false"
        >Shop Now</a>
      </div>
    </div>
  </header>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue';
import { Bike, Search, ShoppingCart, Menu, X } from 'lucide-vue-next';

const scrolled = ref(false);
const mobileMenuOpen = ref(false);

const navLinks = [
  { label: 'Bikes', href: '#featured' },
  { label: 'Categories', href: '#categories' },
  { label: 'Why Us', href: '#features' },
  { label: 'Reviews', href: '#testimonials' },
  { label: 'Contact', href: '#contact' },
];

function handleScroll() {
  scrolled.value = window.scrollY > 40;
}

onMounted(() => window.addEventListener('scroll', handleScroll));
onUnmounted(() => window.removeEventListener('scroll', handleScroll));
</script>
