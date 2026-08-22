"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { LayoutDashboard, Building2, KanbanSquare, Settings, LogOut } from "lucide-react";
import { createClient } from "@/lib/supabase/client";
import { useRouter } from "next/navigation";

const NAV = [
  { href: "/dashboard", label: "Dashboard", icon: LayoutDashboard },
  { href: "/companies", label: "Companies", icon: Building2 },
  { href: "/pipeline", label: "Pipeline", icon: KanbanSquare },
  { href: "/settings", label: "Settings", icon: Settings },
];

export function Sidebar({ email }: { email: string | null }) {
  const pathname = usePathname();
  const router = useRouter();
  const supabase = createClient();

  async function signOut() {
    await supabase.auth.signOut();
    router.push("/login");
    router.refresh();
  }

  return (
    <aside className="flex h-screen w-60 shrink-0 flex-col border-r border-line bg-white">
      <div className="flex items-center gap-2 px-5 py-5">
        <span className="h-2.5 w-2.5 rounded-full bg-indigo shadow-[0_0_0_4px_theme(colors.indigo.tint)]" />
        <span className="font-display text-[17px] font-semibold">Roster</span>
      </div>

      <nav className="flex-1 space-y-1 px-3">
        {NAV.map(({ href, label, icon: Icon }) => {
          const active = pathname === href || pathname.startsWith(href + "/");
          return (
            <Link
              key={href}
              href={href}
              className={
                "flex items-center gap-2.5 rounded-xl2 px-3 py-2.5 text-[14px] font-medium transition-colors " +
                (active
                  ? "bg-indigo-tint text-indigo"
                  : "text-ink-muted hover:bg-canvas-deep hover:text-ink")
              }
            >
              <Icon size={17} strokeWidth={2} />
              {label}
            </Link>
          );
        })}
      </nav>

      <div className="border-t border-line px-3 py-4">
        <div className="mb-2 truncate px-3 font-mono text-[11px] text-ink-faint">{email}</div>
        <button
          onClick={signOut}
          className="flex w-full items-center gap-2.5 rounded-xl2 px-3 py-2.5 text-[14px] font-medium text-ink-muted transition-colors hover:bg-canvas-deep hover:text-ink"
        >
          <LogOut size={17} strokeWidth={2} />
          Sign out
        </button>
      </div>
    </aside>
  );
}
