import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { Card } from "@/components/ui/Card";
import { StatusBadge } from "@/components/companies/StatusBadge";
import { STATUS_OPTIONS } from "@/lib/constants";
import { formatDate, timeAgo } from "@/lib/utils";
import type { Company, OutreachStatus } from "@/lib/types";
import { Building2, Phone, CalendarClock, TrendingUp } from "lucide-react";

export const dynamic = "force-dynamic";

export default async function DashboardPage() {
  const supabase = createClient();

  const { data: companies } = await supabase
    .from("companies")
    .select("*")
    .order("updated_at", { ascending: false });

  const list = (companies ?? []) as Company[];

  const counts: Record<OutreachStatus, number> = STATUS_OPTIONS.reduce(
    (acc, s) => ({ ...acc, [s.value]: 0 }),
    {} as Record<OutreachStatus, number>
  );
  list.forEach((c) => (counts[c.outreach_status] = (counts[c.outreach_status] ?? 0) + 1));

  const totalActive = list.length;
  const contactedOrFurther = list.filter(
    (c) => !["not_contacted", "researching"].includes(c.outreach_status)
  ).length;
  const inLateStage = list.filter((c) =>
    ["meeting_scheduled", "teaming_discussion", "teaming_signed"].includes(c.outreach_status)
  ).length;

  const today = new Date().toISOString().slice(0, 10);
  const upcoming = list
    .filter((c) => c.next_action_date && c.next_action_date >= today)
    .sort((a, b) => (a.next_action_date! < b.next_action_date! ? -1 : 1))
    .slice(0, 6);

  const overdue = list.filter((c) => c.next_action_date && c.next_action_date < today);

  const { data: recentActivities } = await supabase
    .from("activities")
    .select("*, companies(name, id)")
    .order("created_at", { ascending: false })
    .limit(6);

  return (
    <div className="mx-auto max-w-6xl px-8 py-10">
      <div className="mb-8">
        <h1 className="font-display text-[26px] font-semibold">Dashboard</h1>
        <p className="mt-1 text-[14px] text-ink-muted">
          Where every company in your roster actually stands.
        </p>
      </div>

      <div className="mb-8 grid grid-cols-4 gap-4">
        <KpiCard icon={Building2} label="Total Companies" value={totalActive} />
        <KpiCard icon={Phone} label="Contacted or Further" value={contactedOrFurther} />
        <KpiCard icon={TrendingUp} label="In Late-Stage Talks" value={inLateStage} accent="teal" />
        <KpiCard
          icon={CalendarClock}
          label="Overdue Next Actions"
          value={overdue.length}
          accent={overdue.length > 0 ? "coral" : "gray"}
        />
      </div>

      <div className="mb-8 grid grid-cols-3 gap-4">
        <Card className="col-span-2 p-6">
          <h2 className="mb-4 font-display text-[15px] font-semibold">Pipeline Funnel</h2>
          <div className="space-y-2.5">
            {STATUS_OPTIONS.filter((s) => !["declined", "not_pursuing"].includes(s.value)).map(
              (s) => {
                const n = counts[s.value] ?? 0;
                const pct = totalActive ? Math.round((n / totalActive) * 100) : 0;
                return (
                  <div key={s.value} className="flex items-center gap-3">
                    <div className="w-40 shrink-0 text-[13px] text-ink-muted">{s.label}</div>
                    <div className="h-6 flex-1 overflow-hidden rounded-full bg-canvas-deep">
                      <div
                        className="h-full rounded-full bg-indigo transition-all"
                        style={{ width: `${Math.max(pct, n > 0 ? 4 : 0)}%` }}
                      />
                    </div>
                    <div className="w-8 shrink-0 text-right font-mono text-[12px] text-ink-muted">
                      {n}
                    </div>
                  </div>
                );
              }
            )}
          </div>
        </Card>

        <Card className="p-6">
          <h2 className="mb-4 font-display text-[15px] font-semibold">Upcoming Next Actions</h2>
          {upcoming.length === 0 ? (
            <p className="text-[13px] text-ink-muted">Nothing scheduled — add a next action from any company.</p>
          ) : (
            <ul className="space-y-3">
              {upcoming.map((c) => (
                <li key={c.id}>
                  <Link href={`/companies/${c.id}`} className="group block">
                    <div className="font-medium text-[13.5px] group-hover:text-indigo">{c.name}</div>
                    <div className="truncate text-[12.5px] text-ink-muted">{c.next_action}</div>
                    <div className="font-mono text-[11px] text-ink-faint">
                      {formatDate(c.next_action_date)}
                    </div>
                  </Link>
                </li>
              ))}
            </ul>
          )}
        </Card>
      </div>

      <Card className="p-6">
        <h2 className="mb-4 font-display text-[15px] font-semibold">Recent Activity</h2>
        {!recentActivities || recentActivities.length === 0 ? (
          <p className="text-[13px] text-ink-muted">No activity logged yet.</p>
        ) : (
          <ul className="divide-y divide-line">
            {recentActivities.map((a: any) => (
              <li key={a.id} className="flex items-center justify-between py-3">
                <div>
                  <Link
                    href={`/companies/${a.companies?.id}`}
                    className="font-medium text-[13.5px] hover:text-indigo"
                  >
                    {a.companies?.name ?? "—"}
                  </Link>
                  <div className="text-[12.5px] text-ink-muted">
                    {a.subject || a.notes || a.type}
                  </div>
                </div>
                <div className="font-mono text-[11px] text-ink-faint">{timeAgo(a.created_at)}</div>
              </li>
            ))}
          </ul>
        )}
      </Card>
    </div>
  );
}

function KpiCard({
  icon: Icon,
  label,
  value,
  accent = "indigo",
}: {
  icon: any;
  label: string;
  value: number;
  accent?: "indigo" | "teal" | "coral" | "gray";
}) {
  const accentClasses: Record<string, string> = {
    indigo: "bg-indigo-tint text-indigo",
    teal: "bg-teal-tint text-teal",
    coral: "bg-coral-tint text-coral",
    gray: "bg-canvas-deep text-ink-muted",
  };
  return (
    <Card className="p-5">
      <div className={`mb-3 inline-flex h-9 w-9 items-center justify-center rounded-xl2 ${accentClasses[accent]}`}>
        <Icon size={17} />
      </div>
      <div className="font-display text-[24px] font-semibold">{value}</div>
      <div className="text-[12.5px] text-ink-muted">{label}</div>
    </Card>
  );
}
