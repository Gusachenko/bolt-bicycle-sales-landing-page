<template>
  <section id="features" class="py-24 bg-gray-950 text-white overflow-hidden">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="grid lg:grid-cols-2 gap-16 items-center">
        <div>
          <span class="text-brand-400 font-semibold text-sm uppercase tracking-widest">Why CycleRide</span>
          <h2 class="font-display text-4xl sm:text-5xl font-bold text-white mt-2 mb-6 leading-tight">
            Built Different.<br />Ridden Better.
          </h2>
          <p class="text-gray-400 text-lg leading-relaxed mb-10">
            We don't just sell bikes — we craft experiences. Every component is carefully selected, every frame precision-tested, every detail designed to elevate your ride.
          </p>

          <div class="grid sm:grid-cols-2 gap-6">
            <div
              v-for="feature in features"
              :key="feature.title"
              class="group p-5 rounded-xl bg-white/5 border border-white/8 hover:bg-white/10 hover:border-white/15 transition-all duration-300"
            >
              <div class="w-10 h-10 rounded-lg flex items-center justify-center mb-4" :class="feature.color">
                <component :is="feature.icon" class="w-5 h-5 text-white" />
              </div>
              <h3 class="font-semibold text-white text-base mb-1.5">{{ feature.title }}</h3>
              <p class="text-gray-400 text-sm leading-relaxed">{{ feature.description }}</p>
            </div>
          </div>
        </div>

        <div class="relative">
          <div class="relative rounded-2xl overflow-hidden shadow-2xl">
            <img
              src="https://images.pexels.com/photos/248547/pexels-photo-248547.jpeg?auto=compress&cs=tinysrgb&w=800"
              alt="Bike workshop"
              class="w-full h-[500px] object-cover"
            />
            <div class="absolute inset-0 bg-gradient-to-t from-gray-950/60 to-transparent"></div>
          </div>

          <div class="absolute -bottom-6 -left-6 bg-brand-600 rounded-2xl p-5 shadow-2xl shadow-brand-900/50">
            <div class="flex items-center gap-3">
              <div class="w-12 h-12 bg-white/20 rounded-xl flex items-center justify-center">
                <Shield class="w-6 h-6 text-white" />
              </div>
              <div>
                <div class="font-display text-2xl font-bold text-white">5 Years</div>
                <div class="text-brand-200 text-sm">Frame Warranty</div>
              </div>
            </div>
          </div>

          <div class="absolute -top-6 -right-6 bg-white rounded-2xl p-5 shadow-2xl">
            <div class="flex items-center gap-3">
              <div class="w-12 h-12 bg-amber-100 rounded-xl flex items-center justify-center">
                <Star class="w-6 h-6 text-amber-500 fill-amber-500" />
              </div>
              <div>
                <div class="font-display text-2xl font-bold text-gray-900">4.9/5</div>
                <div class="text-gray-500 text-sm">12,000+ Reviews</div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { Shield, Star, Wrench, Truck, RotateCcw, Headphones, Award, Zap } from 'lucide-vue-next';

const features = [
  {
    title: 'Expert Assembly',
    description: 'Every bike is professionally assembled and quality-checked before delivery.',
    icon: Wrench,
    color: 'bg-brand-600',
  },
  {
    title: 'Free Delivery',
    description: 'Free shipping on all orders over $500. Fast, safe, trackable.',
    icon: Truck,
    color: 'bg-emerald-600',
  },
  {
    title: '30-Day Returns',
    description: "Not happy? Return it hassle-free within 30 days for a full refund.",
    icon: RotateCcw,
    color: 'bg-accent-600',
  },
  {
    title: '24/7 Support',
    description: 'Our cycling experts are always ready to help you with any questions.',
    icon: Headphones,
    color: 'bg-sky-600',
  },
  {
    title: 'Award Winning',
    description: 'Recognized by cycling associations for product quality and service.',
    icon: Award,
    color: 'bg-rose-600',
  },
  {
    title: 'Performance Tested',
    description: 'All bikes tested for peak performance under real-world conditions.',
    icon: Zap,
    color: 'bg-violet-600',
  },
];
</script>
