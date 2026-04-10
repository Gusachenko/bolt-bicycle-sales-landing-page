<template>
  <section id="contact" class="py-24 bg-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="relative bg-gradient-to-br from-gray-900 to-gray-800 rounded-3xl overflow-hidden">
        <div class="absolute inset-0 opacity-10">
          <img
            src="https://images.pexels.com/photos/1149601/pexels-photo-1149601.jpeg?auto=compress&cs=tinysrgb&w=1200"
            alt="Background"
            class="w-full h-full object-cover"
          />
        </div>
        <div class="absolute top-0 right-0 w-96 h-96 bg-brand-600/20 rounded-full blur-3xl -translate-y-1/2 translate-x-1/2"></div>
        <div class="absolute bottom-0 left-0 w-64 h-64 bg-accent-500/15 rounded-full blur-3xl translate-y-1/2 -translate-x-1/2"></div>

        <div class="relative z-10 py-16 px-8 lg:py-20 lg:px-16 grid lg:grid-cols-2 gap-10 items-center">
          <div>
            <span class="inline-flex items-center gap-2 bg-brand-500/20 border border-brand-400/30 text-brand-300 text-sm font-medium px-4 py-1.5 rounded-full mb-5">
              <Mail class="w-4 h-4" />
              Newsletter
            </span>
            <h2 class="font-display text-4xl sm:text-5xl font-bold text-white leading-tight mb-4">
              Stay in the Loop
            </h2>
            <p class="text-gray-300 text-lg leading-relaxed">
              Get exclusive deals, new arrivals, and cycling tips delivered straight to your inbox. No spam, unsubscribe anytime.
            </p>
            <div class="flex flex-wrap gap-4 mt-6">
              <div v-for="perk in perks" :key="perk" class="flex items-center gap-2 text-gray-300 text-sm">
                <CheckCircle class="w-4 h-4 text-brand-400 shrink-0" />
                {{ perk }}
              </div>
            </div>
          </div>

          <div>
            <form @submit.prevent="subscribe" class="space-y-4">
              <div>
                <input
                  v-model="name"
                  type="text"
                  placeholder="Your first name"
                  class="w-full bg-white/10 border border-white/20 text-white placeholder-gray-400 rounded-xl px-5 py-3.5 focus:outline-none focus:border-brand-400 focus:bg-white/15 transition-all"
                />
              </div>
              <div>
                <input
                  v-model="email"
                  type="email"
                  placeholder="Your email address"
                  required
                  class="w-full bg-white/10 border border-white/20 text-white placeholder-gray-400 rounded-xl px-5 py-3.5 focus:outline-none focus:border-brand-400 focus:bg-white/15 transition-all"
                />
              </div>
              <button
                type="submit"
                :disabled="subscribing || subscribed"
                class="w-full bg-brand-600 hover:bg-brand-500 disabled:opacity-70 text-white font-semibold px-8 py-3.5 rounded-xl transition-all duration-200 flex items-center justify-center gap-2"
              >
                <span v-if="subscribed" class="flex items-center gap-2">
                  <CheckCircle class="w-5 h-5" />
                  You're subscribed!
                </span>
                <span v-else-if="subscribing">Subscribing...</span>
                <span v-else class="flex items-center gap-2">
                  Subscribe Now
                  <ArrowRight class="w-4 h-4" />
                </span>
              </button>
              <p class="text-gray-400 text-xs text-center">By subscribing you agree to our Privacy Policy.</p>
            </form>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { ref } from 'vue';
import { Mail, CheckCircle, ArrowRight } from 'lucide-vue-next';

const name = ref('');
const email = ref('');
const subscribing = ref(false);
const subscribed = ref(false);

const perks = [
  'Exclusive member deals',
  'New arrivals first',
  'Cycling tips & guides',
];

async function subscribe() {
  if (!email.value) return;
  subscribing.value = true;
  await new Promise(r => setTimeout(r, 1200));
  subscribing.value = false;
  subscribed.value = true;
  name.value = '';
  email.value = '';
}
</script>
