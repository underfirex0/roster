import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { StatusBadge, PriorityBadge } from "@/components/companies/StatusBadge";
import { STATUS_OPTIONS, PRIORITY_OPTIONS } from "@/lib/constants";
import { Button } from "@/components/ui/Button";
import { Plus, Search } from "lucide-react";
import type { Company } from "@/lib/types";

export const dynamic = "force-dynamic";

export default async function CompaniesPage({
  searchParams,
}: {
  searchParams: { q?: string; status?: string; priority?: string };
}) {
  const supabase = createClient();
  let query = supabase.from("companies").select("*").order("updated_at", { ascending: false });

  if (searchParams.q) {
    query = query.ilike("name", `%${searchParams.q}%`);
  }
  if (searchParams.status) {
    query = query.eq("outreach_status", searchParams.status);
  }
  if (searchParams.priority) {
    query = query.eq("priority", searchParams.priority);
  }

  const { data: companies } = await query;
  const list = (companies ?? []) as Company[];

  return (
    <div className="mx-auto max-w-6xl px-8 py-10">
      <div className="mb-6 flex items-center justify-between">
        <div>
          <h1 className="font-display text-[26px] font-semibold">Companies</h1>
          <p className="mt-1 text-[14px] text-ink-muted">{list.length} in your roster</p>
        </div>
        <Link href="/companies/new">
          <Button>
            <Plus size={16} /> Add Company
          </Button>
        </Link>
      </div>

      <form className="mb-6 flex flex-wrap gap-3" method="GET">
        <div className="relative min-w-[240px] flex-1">
          <Search size={15} className="pointer-events-none absolute left-3.5 top-1/2 -translate-y-1/2 text-ink-faint" />
          <input
            type="text"
            name="q"
            defaultValue={searchParams.q}
            placeholder="Search by company name…"
            className="w-full rounded-xl2 border border-line bg-white py-2.5 pl-9 pr-3.5 text-[14px] focus:border-indigo focus:outline-none"
          />
        </div>
        <select
          name="status"
          defaultValue={searchParams.status ?? ""}
          className="rounded-xl2 border border-line bg-white px-3.5 py-2.5 text-[13.5px] focus:border-indigo focus:outline-none"
        >
          <option value="">All statuses</option>
          {STATUS_OPTIONS.map((s) => (
            <option key={s.value} value={s.value}>
              {s.label}
            </option>
          ))}
        </select>
        <select
          name="priority"
          defaultValue={searchParams.priority ?? ""}
          className="rounded-xl2 border border-line bg-white px-3.5 py-2.5 text-[13.5px] focus:border-indigo focus:outline-none"
        >
          <option value="">All priorities</option>
          {PRIORITY_OPTIONS.map((p) => (
            <option key={p.value} value={p.value}>
              {p.label}
            </option>
          ))}
        </select>
        <Button type="submit" variant="subtle">
          Filter
        </Button>
        {(searchParams.q || searchParams.status || searchParams.priority) && (
          <Link href="/companies">
            <Button type="button" variant="ghost">
              Clear
            </Button>
          </Link>
        )}
      </form>

      <div className="overflow-hidden rounded-2xl2 border border-line bg-white">
        <table className="w-full text-[13.5px]">
          <thead>
            <tr className="border-b border-line bg-canvas-deep/60 text-left font-mono text-[11px] uppercase tracking-wide text-ink-muted">
              <th className="px-5 py-3 font-medium">Company</th>
              <th className="px-5 py-3 font-medium">Location</th>
              <th className="px-5 py-3 font-medium">Priority</th>
              <th className="px-5 py-3 font-medium">Status</th>
              <th className="px-5 py-3 font-medium">Next Action</th>
            </tr>
          </thead>
          <tbody>
            {list.map((c) => (
              <tr key={c.id} className="border-b border-line last:border-0 hover:bg-canvas-deep/40">
                <td className="px-5 py-3.5">
                  <Link href={`/companies/${c.id}`} className="font-medium hover:text-indigo">
                    {c.name}
                  </Link>
                  {c.categories?.length > 0 && (
                    <div className="mt-0.5 text-[12px] text-ink-faint">
                      {c.categories.slice(0, 3).join(" · ")}
                    </div>
                  )}
                </td>
                <td className="px-5 py-3.5 text-ink-muted">
                  {[c.hq_city, c.hq_state].filter(Boolean).join(", ") || "—"}
                </td>
                <td className="px-5 py-3.5">
                  <PriorityBadge priority={c.priority} />
                </td>
                <td className="px-5 py-3.5">
                  <StatusBadge status={c.outreach_status} />
                </td>
                <td className="px-5 py-3.5 text-ink-muted">
                  {c.next_action ? (
                    <span className="truncate">{c.next_action}</span>
                  ) : (
                    <span className="text-ink-faint">—</span>
                  )}
                </td>
              </tr>
            ))}
            {list.length === 0 && (
              <tr>
                <td colSpan={5} className="px-5 py-12 text-center text-ink-muted">
                  No companies match these filters yet.
                </td>
              </tr>
            )}
          </tbody>
        </table>
      </div>
    </div>
  );
}
