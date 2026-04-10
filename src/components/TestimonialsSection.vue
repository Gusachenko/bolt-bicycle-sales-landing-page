<template>
  <section id="testimonials" class="py-24 bg-gray-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="text-center mb-14">
        <span class="text-brand-600 font-semibold text-sm uppercase tracking-widest">Customer Stories</span>
        <h2 class="font-display text-4xl sm:text-5xl font-bold text-gray-900 mt-2 mb-4">Loved By Riders</h2>
        <p class="text-gray-500 text-lg max-w-xl mx-auto">Real stories from real cyclists who found their perfect ride with CycleRide.</p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <div
          v-for="(review, i) in reviews"
          :key="i"
          class="bg-white rounded-2xl p-6 shadow-sm hover:shadow-md transition-shadow duration-300 flex flex-col"
        >
          <div class="flex items-center gap-0.5 mb-4">
            <Star
              v-for="s in 5"
              :key="s"
              class="w-4 h-4 text-amber-400 fill-amber-400"
            />
          </div>
          <blockquote class="text-gray-700 leading-relaxed flex-1 mb-5 text-[15px]">
            "{{ review.text }}"
          </blockquote>
          <div class="flex items-center gap-3 pt-4 border-t border-gray-100">
            <img
              :src="review.avatar"
              :alt="review.name"
              class="w-10 h-10 rounded-full object-cover"
            />
            <div>
              <div class="font-semibold text-gray-900 text-sm">{{ review.name }}</div>
              <div class="text-gray-400 text-xs">{{ review.role }}</div>
            </div>
            <div class="ml-auto">
              <span class="text-xs bg-brand-50 text-brand-600 font-semibold px-2.5 py-1 rounded-full">{{ review.bike }}</span>
            </div>
          </div>
        </div>
      </div>

      <div class="mt-14 bg-brand-600 rounded-2xl p-8 lg:p-12">
        <div class="flex flex-wrap items-center justify-between gap-8">
          <div>
            <h3 class="font-display text-3xl font-bold text-white mb-2">Join 12,000+ Happy Riders</h3>
            <p class="text-brand-200 text-lg">Trusted by cyclists across 50+ countries worldwide.</p>
          </div>
          <div class="flex flex-wrap gap-8">
            <div v-for="stat in brandStats" :key="stat.label" class="text-center">
              <div class="font-display text-3xl font-bold text-white">{{ stat.value }}</div>
              <div class="text-brand-200 text-sm mt-0.5">{{ stat.label }}</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { Star } from 'lucide-vue-next';

const reviews = [
  {
    text: "The Trek mountain bike I ordered arrived perfectly assembled. The ride quality is exceptional — it handles rocky trails like a dream. Best purchase I've made this year.",
    name: 'James Whitfield',
    role: 'Mountain Biker, Colorado',
    avatar: 'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=100',
    bike: 'Mountain Pro',
  },
  {
    text: "I was skeptical about buying a bike online, but CycleRide made it seamless. The electric bike I got is incredible — silent, powerful, and beautifully designed.",
    name: 'Sarah Chen',
    role: 'Daily Commuter, San Francisco',
    avatar: 'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&w=100',
    bike: 'E-Urban X',
  },
  {
    text: "Customer service went above and beyond helping me choose the right road bike for my fitness level. The Merida Scultura I chose has transformed my weekend rides.",
    name: 'Lucas Martinez',
    role: 'Road Cyclist, Austin',
    avatar: 'https://images.pexels.com/photos/1222271/pexels-photo-1222271.jpeg?auto=compress&cs=tinysrgb&w=100',
    bike: 'Road Elite',
  },
  {
    text: "Bought two kids bikes for my children and they absolutely love them. Safe, durable, and the delivery was incredibly fast. Will definitely shop here again.",
    name: 'Emma Thompson',
    role: 'Parent of two, Chicago',
    avatar: 'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=100',
    bike: "Kids' Series",
  },
  {
    text: "The quality of this urban bike surpassed my expectations at this price point. Smooth gear shifts, comfortable geometry, and it looks stunning on the streets.",
    name: 'David Kim',
    role: 'Urban Explorer, New York',
    avatar: 'https://images.pexels.com/photos/614810/pexels-photo-614810.jpeg?auto=compress&cs=tinysrgb&w=100',
    bike: 'City Glide',
  },
  {
    text: "Five stars across the board. The 30-day return policy gave me confidence to try a new style. The bike was perfect and I've now recommended CycleRide to everyone I know.",
    name: 'Natalie Ross',
    role: 'Fitness Cyclist, Seattle',
    avatar: 'https://images.pexels.com/photos/712513/pexels-photo-712513.jpeg?auto=compress&cs=tinysrgb&w=100',
    bike: 'Road Sport',
  },
];

const brandStats = [
  { value: '12K+', label: 'Customers' },
  { value: '500+', label: 'Models' },
  { value: '50+', label: 'Countries' },
  { value: '98%', label: 'Satisfaction' },
];
</script>
