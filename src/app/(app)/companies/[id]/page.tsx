import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { updateCompany, deleteCompany } from "@/app/actions/companies";
import { Card } from "@/components/ui/Card";
import { Input, Select, Textarea, Label } from "@/components/ui/Field";
import { Button } from "@/components/ui/Button";
import { QuickStatusSelect } from "@/components/companies/QuickStatusSelect";
import { PriorityBadge } from "@/components/companies/StatusBadge";
import { ContactsPanel } from "@/components/companies/ContactsPanel";
import { ActivityPanel } from "@/components/companies/ActivityPanel";
import { PRIORITY_OPTIONS } from "@/lib/constants";
import { ArrowLeft, Globe, Phone, Mail, MapPin } from "lucide-react";
import type { Company, Contact, Activity } from "@/lib/types";

export const dynamic = "force-dynamic";

export default async function CompanyDetailPage({ params }: { params: { id: string } }) {
  const supabase = createClient();

  const { data: company } = await supabase
    .from("companies")
    .select("*")
    .eq("id", params.id)
    .single();

  if (!company) notFound();
  const c = company as Company;

  const { data: contacts } = await supabase
    .from("contacts")
    .select("*")
    .eq("company_id", c.id)
    .order("is_primary", { ascending: false });

  const { data: activities } = await supabase
    .from("activities")
    .select("*")
    .eq("company_id", c.id)
    .order("activity_date", { ascending: false })
    .order("created_at", { ascending: false });

  return (
    <div className="mx-auto max-w-5xl px-8 py-10">
      <Link href="/companies" className="mb-5 flex items-center gap-1.5 text-[13.5px] text-ink-muted hover:text-ink">
        <ArrowLeft size={15} /> Back to companies
      </Link>

      <div className="mb-7 flex items-start justify-between">
        <div>
          <h1 className="font-display text-[26px] font-semibold">{c.name}</h1>
          <div className="mt-2 flex items-center gap-2.5">
            <QuickStatusSelect companyId={c.id} value={c.outreach_status} />
            <PriorityBadge priority={c.priority} />
          </div>
        </div>
      </div>

      <div className="grid grid-cols-12 gap-6">
        <div className="col-span-7 space-y-6">
          <Card className="p-6">
            <ActivityPanel companyId={c.id} activities={(activities ?? []) as Activity[]} />
          </Card>
          <Card className="p-6">
            <ContactsPanel companyId={c.id} contacts={(contacts ?? []) as Contact[]} />
          </Card>
        </div>

        <div className="col-span-5 space-y-6">
          <Card className="p-6">
            <div className="mb-4 space-y-2 text-[13.5px] text-ink-muted">
              {c.website && (
                <div className="flex items-center gap-2">
                  <Globe size={14} className="text-ink-faint" />
                  <a href={`https://${c.website.replace(/^https?:\/\//, "")}`} target="_blank" className="hover:text-indigo">
                    {c.website}
                  </a>
                </div>
              )}
              {c.phone && (
                <div className="flex items-center gap-2">
                  <Phone size={14} className="text-ink-faint" /> {c.phone}
                </div>
              )}
              {c.email && (
                <div className="flex items-center gap-2">
                  <Mail size={14} className="text-ink-faint" /> {c.email}
                </div>
              )}
              {(c.hq_city || c.hq_state) && (
                <div className="flex items-center gap-2">
                  <MapPin size={14} className="text-ink-faint" />
                  {[c.hq_city, c.hq_state].filter(Boolean).join(", ")}
                </div>
              )}
            </div>

            {(c.categories?.length > 0 || c.certifications?.length > 0) && (
              <div className="mb-4 flex flex-wrap gap-1.5">
                {c.categories?.map((cat) => (
                  <span key={cat} className="rounded-full bg-teal-tint px-2.5 py-1 font-mono text-[11px] text-teal">
                    {cat}
                  </span>
                ))}
                {c.certifications?.map((cert) => (
                  <span key={cert} className="rounded-full bg-indigo-tint px-2.5 py-1 font-mono text-[11px] text-indigo">
                    {cert}
                  </span>
                ))}
              </div>
            )}

            <details className="group">
              <summary className="cursor-pointer text-[13px] font-medium text-indigo">
                Edit profile
              </summary>
              <form action={updateCompany.bind(null, c.id)} className="mt-4 space-y-4">
                <div>
                  <Label>Company name</Label>
                  <Input name="name" defaultValue={c.name} required />
                </div>
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <Label>HQ City</Label>
                    <Input name="hq_city" defaultValue={c.hq_city ?? ""} />
                  </div>
                  <div>
                    <Label>HQ State</Label>
                    <Input name="hq_state" defaultValue={c.hq_state ?? ""} />
                  </div>
                </div>
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <Label>Website</Label>
                    <Input name="website" defaultValue={c.website ?? ""} />
                  </div>
                  <div>
                    <Label>Phone</Label>
                    <Input name="phone" defaultValue={c.phone ?? ""} />
                  </div>
                </div>
                <div>
                  <Label>General email</Label>
                  <Input name="email" defaultValue={c.email ?? ""} />
                </div>
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <Label>Priority</Label>
                    <Select name="priority" defaultValue={c.priority}>
                      {PRIORITY_OPTIONS.map((p) => (
                        <option key={p.value} value={p.value}>
                          {p.label}
                        </option>
                      ))}
                    </Select>
                  </div>
                  <div>
                    <Label>Size / business flag</Label>
                    <Input name="size_flag" defaultValue={c.size_flag ?? ""} />
                  </div>
                </div>
                <div>
                  <Label>Categories (comma-separated)</Label>
                  <Input name="categories" defaultValue={c.categories?.join(", ") ?? ""} />
                </div>
                <div>
                  <Label>Certifications (comma-separated)</Label>
                  <Input name="certifications" defaultValue={c.certifications?.join(", ") ?? ""} />
                </div>
                <div className="grid grid-cols-2 gap-3">
                  <div>
                    <Label>Next action</Label>
                    <Input name="next_action" defaultValue={c.next_action ?? ""} placeholder="Send teaming agreement" />
                  </div>
                  <div>
                    <Label>Next action date</Label>
                    <Input type="date" name="next_action_date" defaultValue={c.next_action_date ?? ""} />
                  </div>
                </div>
                <div>
                  <Label>Notes</Label>
                  <Textarea name="notes" defaultValue={c.notes ?? ""} className="min-h-[140px]" />
                </div>
                <Button type="submit" size="sm">
                  Save changes
                </Button>
              </form>
            </details>
          </Card>

          <form action={deleteCompany.bind(null, c.id)}>
            <Button type="submit" variant="danger" size="sm" className="w-full">
              Delete company
            </Button>
          </form>
        </div>
      </div>
    </div>
  );
}
