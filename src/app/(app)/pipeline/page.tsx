import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { PIPELINE_COLUMNS, STATUS_LABEL } from "@/lib/constants";
import { PriorityBadge } from "@/components/companies/StatusBadge";
import { QuickStatusSelect } from "@/components/companies/QuickStatusSelect";
import type { Company } from "@/lib/types";

export const dynamic = "force-dynamic";

export default async function PipelinePage() {
  const supabase = createClient();
  const { data: companies } = await supabase
    .from("companies")
    .select("*")
    .in("outreach_status", PIPELINE_COLUMNS)
    .order("priority", { ascending: true })
    .order("updated_at", { ascending: false });

  const list = (companies ?? []) as Company[];
  const byStatus = PIPELINE_COLUMNS.reduce<Record<string, Company[]>>((acc, s) => {
    acc[s] = list.filter((c) => c.outreach_status === s);
    return acc;
  }, {});

  return (
    <div className="px-8 py-10">
      <div className="mb-6">
        <h1 className="font-display text-[26px] font-semibold">Pipeline</h1>
        <p className="mt-1 text-[14px] text-ink-muted">
          Working view — change a company&apos;s stage right from its card.
        </p>
      </div>

      <div className="flex gap-4 overflow-x-auto pb-4">
        {PIPELINE_COLUMNS.map((status) => (
          <div key={status} className="w-72 shrink-0">
            <div className="mb-3 flex items-center justify-between px-1">
              <h2 className="font-mono text-[11.5px] font-semibold uppercase tracking-wide text-ink-muted">
                {STATUS_LABEL[status]}
              </h2>
              <span className="rounded-full bg-canvas-deep px-2 py-0.5 font-mono text-[11px] text-ink-muted">
                {byStatus[status]?.length ?? 0}
              </span>
            </div>

            <div className="min-h-[120px] space-y-2.5 rounded-2xl2 bg-canvas-deep/50 p-2.5">
              {(byStatus[status] ?? []).map((c) => (
                <div key={c.id} className="rounded-xl2 border border-line bg-white p-3.5 shadow-sm2">
                  <Link href={`/companies/${c.id}`} className="font-medium text-[13.5px] hover:text-indigo">
                    {c.name}
                  </Link>
                  <div className="mt-1 flex items-center justify-between">
                    <PriorityBadge priority={c.priority} />
                  </div>
                  {c.next_action && (
                    <div className="mt-2 truncate text-[12px] text-ink-muted">{c.next_action}</div>
                  )}
                  <div className="mt-2.5">
                    <QuickStatusSelect companyId={c.id} value={c.outreach_status} />
                  </div>
                </div>
              ))}
              {(byStatus[status] ?? []).length === 0 && (
                <div className="px-2 py-6 text-center text-[12.5px] text-ink-faint">Empty</div>
              )}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}
