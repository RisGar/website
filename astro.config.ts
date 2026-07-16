import { defineConfig, fontProviders } from "astro/config";
import sitemap from "@astrojs/sitemap";

import tailwindcss from "@tailwindcss/vite";

// https://astro.build/config
export default defineConfig({
  prefetch: {
    prefetchAll: true,
  },

  integrations: [sitemap()],
  site: "https://rishab-garg.de",
  output: "static",

  vite: {
    plugins: [tailwindcss()],
  },

  fonts: [
    {
      name: "DM Sans",
      provider: fontProviders.google(),
      cssVariable: "--font-sans-astro",
    },
    {
      name: "DM Serif Display",
      provider: fontProviders.google(),
      cssVariable: "--font-serif-astro",
    },
  ],
});