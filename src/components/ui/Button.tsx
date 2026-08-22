import { forwardRef, type ButtonHTMLAttributes } from "react";
import { cn } from "@/lib/utils";

interface ButtonProps extends ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: "primary" | "ghost" | "danger" | "subtle";
  size?: "sm" | "md";
}

const base =
  "inline-flex items-center justify-center gap-2 rounded-full font-medium transition-all duration-150 disabled:opacity-50 disabled:pointer-events-none whitespace-nowrap";

const variants: Record<string, string> = {
  primary:
    "bg-indigo text-white border border-indigo hover:bg-indigo-deep hover:-translate-y-px hover:shadow-md2",
  ghost:
    "bg-transparent text-ink border border-line hover:bg-white hover:border-ink-faint",
  subtle: "bg-canvas-deep text-ink hover:bg-line",
  danger: "bg-white text-coral border border-coral/30 hover:bg-coral-tint",
};

const sizes: Record<string, string> = {
  sm: "text-[13px] px-3.5 py-1.5",
  md: "text-[14px] px-5 py-2.5",
};

export const Button = forwardRef<HTMLButtonElement, ButtonProps>(
  ({ className, variant = "primary", size = "md", ...props }, ref) => {
    return (
      <button
        ref={ref}
        className={cn(base, variants[variant], sizes[size], className)}
        {...props}
      />
    );
  }
);
Button.displayName = "Button";
