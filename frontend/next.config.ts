import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  /* config options here */
  reactCompiler: true,
  // Gera .next/standalone para uma imagem Docker de produção enxuta
  output: "standalone",
};

export default nextConfig;
