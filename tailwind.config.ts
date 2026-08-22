import type { Config } from "tailwindcss";

const config: Config = {
  content: ["./src/**/*.{js,ts,jsx,tsx,mdx}"],
  theme: {
    extend: {
      colors: {
        canvas: "#F6F7FB",
        "canvas-deep": "#EBEDF9",
        ink: "#12131F",
        "ink-muted": "#62667C",
        "ink-faint": "#9799AC",
        indigo: {
          DEFAULT: "#4338CA",
          deep: "#2C2591",
          tint: "#ECEBFA",
        },
        teal: {
          DEFAULT: "#0EA5A0",
          tint: "#E1F5F4",
        },
        gold: {
          DEFAULT: "#E8A33D",
          tint: "#FBF0DD",
        },
        coral: {
          DEFAULT: "#C2453A",
          tint: "#F7E2E0",
        },
        line: "#E1E3F1",
      },
      fontFamily: {
        display: ["var(--font-display)", "sans-serif"],
        body: ["var(--font-body)", "sans-serif"],
        mono: ["var(--font-mono)", "monospace"],
      },
      boxShadow: {
        sm2: "0 1px 2px rgba(18,19,31,0.05), 0 1px 10px rgba(18,19,31,0.045)",
        md2: "0 10px 30px rgba(18,19,31,0.09)",
        lg2: "0 24px 70px rgba(18,19,31,0.16)",
      },
      borderRadius: {
        xl2: "16px",
        "2xl2": "20px",
      },
    },
  },
  plugins: [],
};
export default config;
