<template>
  <div class="font-sans">
    <Navbar />
    <HeroSection />
    <FeaturedBikes />
    <CategoriesSection />
    <FeaturesSection />
    <TestimonialsSection />
    <NewsletterSection />
    <FooterSection />
  </div>
</template>

<script setup lang="ts">
import Navbar from './components/Navbar.vue';
import HeroSection from './components/HeroSection.vue';
import FeaturedBikes from './components/FeaturedBikes.vue';
import CategoriesSection from './components/CategoriesSection.vue';
import FeaturesSection from './components/FeaturesSection.vue';
import TestimonialsSection from './components/TestimonialsSection.vue';
import NewsletterSection from './components/NewsletterSection.vue';
import FooterSection from './components/FooterSection.vue';
</script>
