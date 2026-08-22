import { createClient } from "@/lib/supabase/server";
import { Card } from "@/components/ui/Card";
import { CATEGORY_OPTIONS, CERTIFICATION_OPTIONS } from "@/lib/constants";

export const dynamic = "force-dynamic";

export default async function SettingsPage() {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  const { count } = await supabase.from("companies").select("id", { count: "exact", head: true });

  return (
    <div className="mx-auto max-w-2xl px-8 py-10">
      <h1 className="mb-1 font-display text-[26px] font-semibold">Settings</h1>
      <p className="mb-7 text-[14px] text-ink-muted">Account and reference data.</p>

      <div className="space-y-6">
        <Card className="p-6">
          <h2 className="mb-4 font-display text-[15px] font-semibold">Account</h2>
          <div className="space-y-2 text-[13.5px]">
            <div className="flex justify-between border-b border-line pb-2">
              <span className="text-ink-muted">Signed in as</span>
              <span className="font-medium">{user?.email}</span>
            </div>
            <div className="flex justify-between pt-1">
              <span className="text-ink-muted">Companies in roster</span>
              <span className="font-mono font-medium">{count ?? 0}</span>
            </div>
          </div>
        </Card>

        <Card className="p-6">
          <h2 className="mb-1 font-display text-[15px] font-semibold">Category tags</h2>
          <p className="mb-4 text-[13px] text-ink-muted">
            Suggested values when tagging a company&apos;s capabilities. You can still type anything custom.
          </p>
          <div className="flex flex-wrap gap-1.5">
            {CATEGORY_OPTIONS.map((c) => (
              <span key={c} className="rounded-full bg-teal-tint px-2.5 py-1 font-mono text-[11px] text-teal">
                {c}
              </span>
            ))}
          </div>
        </Card>

        <Card className="p-6">
          <h2 className="mb-1 font-display text-[15px] font-semibold">Certification tags</h2>
          <p className="mb-4 text-[13px] text-ink-muted">
            Suggested certification values (SDVOSB, HUBZone, etc.).
          </p>
          <div className="flex flex-wrap gap-1.5">
            {CERTIFICATION_OPTIONS.map((c) => (
              <span key={c} className="rounded-full bg-indigo-tint px-2.5 py-1 font-mono text-[11px] text-indigo">
                {c}
              </span>
            ))}
          </div>
        </Card>
      </div>
    </div>
  );
}
