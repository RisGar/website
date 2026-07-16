import { defineConfig } from "astro/config";
import sitemap from "@astrojs/sitemap";
import tailwindcss from "@tailwindcss/vite";

// https://astro.build/config
export default defineConfig({
  integrations: [sitemap()],
  site: "https://rishab-garg.de",
  output: "static",

  vite: {
    plugins: [tailwindcss()],
  },
});
