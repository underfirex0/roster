import { cn } from "@/lib/utils";

export function Card({ className, children }: { className?: string; children: React.ReactNode }) {
  return (
    <div className={cn("rounded-2xl2 border border-line bg-white shadow-sm2", className)}>
      {children}
    </div>
  );
}

const badgeColors: Record<string, string> = {
  indigo: "bg-indigo-tint text-indigo",
  teal: "bg-teal-tint text-teal",
  gold: "bg-gold-tint text-[#8A5A16]",
  coral: "bg-coral-tint text-coral",
  gray: "bg-canvas-deep text-ink-muted",
};

export function Badge({
  color = "gray",
  children,
  className,
}: {
  color?: keyof typeof badgeColors;
  children: React.ReactNode;
  className?: string;
}) {
  return (
    <span
      className={cn(
        "inline-flex items-center gap-1.5 whitespace-nowrap rounded-full px-2.5 py-1 font-mono text-[11px] font-medium",
        badgeColors[color],
        className
      )}
    >
      {children}
    </span>
  );
}
