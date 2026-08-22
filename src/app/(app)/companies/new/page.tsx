import Link from "next/link";
import { createCompany } from "@/app/actions/companies";
import { Card } from "@/components/ui/Card";
import { Input, Select, Textarea, Label } from "@/components/ui/Field";
import { Button } from "@/components/ui/Button";
import { PRIORITY_OPTIONS, CATEGORY_OPTIONS, CERTIFICATION_OPTIONS } from "@/lib/constants";
import { ArrowLeft } from "lucide-react";

export default function NewCompanyPage() {
  return (
    <div className="mx-auto max-w-2xl px-8 py-10">
      <Link href="/companies" className="mb-5 flex items-center gap-1.5 text-[13.5px] text-ink-muted hover:text-ink">
        <ArrowLeft size={15} /> Back to companies
      </Link>

      <h1 className="mb-1 font-display text-[24px] font-semibold">Add a company</h1>
      <p className="mb-7 text-[14px] text-ink-muted">
        Whatever you already know — you can fill in the rest later.
      </p>

      <Card className="p-7">
        <form action={createCompany} className="space-y-5">
          <div>
            <Label>Company name *</Label>
            <Input name="name" required placeholder="Acme Logistics LLC" />
          </div>

          <div className="grid grid-cols-2 gap-4">
            <div>
              <Label>HQ City</Label>
              <Input name="hq_city" placeholder="Austin" />
            </div>
            <div>
              <Label>HQ State</Label>
              <Input name="hq_state" placeholder="TX" />
            </div>
          </div>

          <div className="grid grid-cols-2 gap-4">
            <div>
              <Label>Website</Label>
              <Input name="website" placeholder="example.com" />
            </div>
            <div>
              <Label>Phone</Label>
              <Input name="phone" placeholder="(555) 555-0100" />
            </div>
          </div>

          <div>
            <Label>General email</Label>
            <Input name="email" type="email" placeholder="info@example.com" />
          </div>

          <div className="grid grid-cols-2 gap-4">
            <div>
              <Label>Priority</Label>
              <Select name="priority" defaultValue="medium">
                {PRIORITY_OPTIONS.map((p) => (
                  <option key={p.value} value={p.value}>
                    {p.label}
                  </option>
                ))}
              </Select>
            </div>
            <div>
              <Label>Size / business flag</Label>
              <Input name="size_flag" placeholder="Small business, Public company, ..." />
            </div>
          </div>

          <div>
            <Label>Categories (comma-separated)</Label>
            <Input name="categories" placeholder={CATEGORY_OPTIONS.slice(0, 3).join(", ")} />
          </div>

          <div>
            <Label>Certifications (comma-separated)</Label>
            <Input name="certifications" placeholder={CERTIFICATION_OPTIONS.slice(0, 3).join(", ")} />
          </div>

          <div>
            <Label>Source</Label>
            <Input name="source" placeholder="Where this lead came from" />
          </div>

          <div>
            <Label>Notes</Label>
            <Textarea name="notes" placeholder="Anything worth remembering before the first call…" />
          </div>

          <div className="flex justify-end gap-3 pt-2">
            <Link href="/companies">
              <Button type="button" variant="ghost">
                Cancel
              </Button>
            </Link>
            <Button type="submit">Save company</Button>
          </div>
        </form>
      </Card>
    </div>
  );
}
