"use client";

import { useState, useTransition } from "react";
import { createActivity, deleteActivity } from "@/app/actions/activities";
import { Button } from "@/components/ui/Button";
import { Input, Select, Textarea, Label } from "@/components/ui/Field";
import { ACTIVITY_TYPE_OPTIONS } from "@/lib/constants";
import { formatDate } from "@/lib/utils";
import { Plus, Trash2, Phone, Mail, Users, Linkedin, StickyNote } from "lucide-react";
import type { Activity } from "@/lib/types";

const ICONS: Record<string, any> = {
  call: Phone,
  email: Mail,
  meeting: Users,
  linkedin: Linkedin,
  note: StickyNote,
};

export function ActivityPanel({ companyId, activities }: { companyId: string; activities: Activity[] }) {
  const [showForm, setShowForm] = useState(false);
  const [isPending, startTransition] = useTransition();

  return (
    <div>
      <div className="mb-3 flex items-center justify-between">
        <h2 className="font-display text-[15px] font-semibold">Activity Log</h2>
        <Button size="sm" variant="ghost" onClick={() => setShowForm((v) => !v)}>
          <Plus size={14} /> {showForm ? "Cancel" : "Log activity"}
        </Button>
      </div>

      {showForm && (
        <form
          action={(fd) => {
            startTransition(async () => {
              await createActivity(companyId, fd);
              setShowForm(false);
            });
          }}
          className="mb-5 space-y-3 rounded-xl2 border border-line bg-canvas p-4"
        >
          <div className="grid grid-cols-2 gap-3">
            <div>
              <Label>Type</Label>
              <Select name="type" defaultValue="call">
                {ACTIVITY_TYPE_OPTIONS.map((t) => (
                  <option key={t.value} value={t.value}>
                    {t.label}
                  </option>
                ))}
              </Select>
            </div>
            <div>
              <Label>Date</Label>
              <Input type="date" name="activity_date" defaultValue={new Date().toISOString().slice(0, 10)} />
            </div>
          </div>
          <div>
            <Label>Subject</Label>
            <Input name="subject" placeholder="e.g. Intro call with Jane Doe" />
          </div>
          <div>
            <Label>Notes</Label>
            <Textarea name="notes" placeholder="What happened, what's next…" />
          </div>
          <Button type="submit" size="sm" disabled={isPending}>
            Save activity
          </Button>
        </form>
      )}

      {activities.length === 0 ? (
        <p className="text-[13px] text-ink-muted">No activity logged yet.</p>
      ) : (
        <ul className="space-y-0">
          {activities.map((a, i) => {
            const Icon = ICONS[a.type] ?? StickyNote;
            return (
              <li key={a.id} className="relative flex gap-3.5 pb-5 pl-1">
                {i < activities.length - 1 && (
                  <span className="absolute left-[15px] top-8 h-full w-px bg-line" />
                )}
                <span className="z-10 flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-indigo-tint text-indigo">
                  <Icon size={13} />
                </span>
                <div className="flex-1 pt-0.5">
                  <div className="flex items-center justify-between">
                    <span className="font-medium text-[13.5px]">{a.subject || a.type}</span>
                    <div className="flex items-center gap-2">
                      <span className="font-mono text-[11px] text-ink-faint">
                        {formatDate(a.activity_date)}
                      </span>
                      <button
                        onClick={() => startTransition(() => deleteActivity(companyId, a.id))}
                        className="text-ink-faint hover:text-coral"
                        aria-label="Delete activity"
                      >
                        <Trash2 size={13} />
                      </button>
                    </div>
                  </div>
                  {a.notes && <p className="mt-0.5 text-[13px] text-ink-muted">{a.notes}</p>}
                </div>
              </li>
            );
          })}
        </ul>
      )}
    </div>
  );
}
