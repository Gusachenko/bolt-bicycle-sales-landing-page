<template>
  <footer class="bg-gray-950 text-gray-400 pt-16 pb-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="grid grid-cols-2 lg:grid-cols-5 gap-10 pb-12 border-b border-white/10">
        <div class="col-span-2">
          <div class="flex items-center gap-2 mb-5">
            <div class="w-8 h-8 bg-brand-600 rounded-lg flex items-center justify-center">
              <Bike class="w-5 h-5 text-white" />
            </div>
            <span class="font-display text-xl font-bold text-white">CycleRide</span>
          </div>
          <p class="text-sm leading-relaxed mb-6 max-w-xs">
            Premium bicycles for every rider. We believe the right bike changes everything — your commute, your health, your life.
          </p>
          <div class="flex items-center gap-3">
            <a
              v-for="social in socials"
              :key="social.label"
              href="#"
              :aria-label="social.label"
              class="w-9 h-9 bg-white/8 hover:bg-brand-600 rounded-lg flex items-center justify-center transition-colors duration-200"
            >
              <component :is="social.icon" class="w-4 h-4 text-gray-400 group-hover:text-white" />
            </a>
          </div>
        </div>

        <div v-for="col in footerLinks" :key="col.title">
          <h4 class="text-white font-semibold text-sm mb-4">{{ col.title }}</h4>
          <ul class="space-y-2.5">
            <li v-for="link in col.links" :key="link">
              <a href="#" class="text-sm hover:text-white transition-colors duration-150">{{ link }}</a>
            </li>
          </ul>
        </div>
      </div>

      <div class="pt-8 flex flex-col sm:flex-row items-center justify-between gap-4 text-sm">
        <p>&copy; 2024 CycleRide. All rights reserved.</p>
        <div class="flex items-center gap-6">
          <a href="#" class="hover:text-white transition-colors">Privacy Policy</a>
          <a href="#" class="hover:text-white transition-colors">Terms of Service</a>
          <a href="#" class="hover:text-white transition-colors">Cookie Policy</a>
        </div>
      </div>
    </div>
  </footer>
</template>

<script setup lang="ts">
import { Bike, Twitter, Instagram, Facebook, Youtube } from 'lucide-vue-next';

const socials = [
  { label: 'Twitter', icon: Twitter },
  { label: 'Instagram', icon: Instagram },
  { label: 'Facebook', icon: Facebook },
  { label: 'YouTube', icon: Youtube },
];

const footerLinks = [
  {
    title: 'Shop',
    links: ['Mountain Bikes', 'Road Bikes', 'Electric Bikes', 'Urban Bikes', "Kids' Bikes", 'Accessories'],
  },
  {
    title: 'Company',
    links: ['About Us', 'Careers', 'Press', 'Blog', 'Partners'],
  },
  {
    title: 'Support',
    links: ['Help Center', 'Shipping Info', 'Returns', 'Track Order', 'Bike Fitting', 'Contact Us'],
  },
];
</script>
