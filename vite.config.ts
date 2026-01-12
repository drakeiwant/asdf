import path from "path";
import { defineConfig, loadEnv } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, ".", "");
  const key = env.GEMINI_API_KEY ?? "";

  return {
    // IMPORTANT:
    // - base: "./" makes the built output (dist/) openable by double-clicking dist/index.html
    //   on Windows/macOS (file://) without a separate web server.
    // - This also works fine for static hosting on Vercel.
    base: "./",
    server: { port: 3000, host: "0.0.0.0" },
    plugins: [react()],
    define: {
      "process.env.API_KEY": JSON.stringify(key),
      "process.env.GEMINI_API_KEY": JSON.stringify(key),
    },
    resolve: { alias: { "@": path.resolve(__dirname, ".") } },
  };
});
