"use client";

import { useState, useTransition } from "react";
import { createContact, deleteContact } from "@/app/actions/contacts";
import { Button } from "@/components/ui/Button";
import { Input, Label } from "@/components/ui/Field";
import { Badge } from "@/components/ui/Card";
import { Plus, Trash2, Star } from "lucide-react";
import type { Contact } from "@/lib/types";

export function ContactsPanel({ companyId, contacts }: { companyId: string; contacts: Contact[] }) {
  const [showForm, setShowForm] = useState(false);
  const [isPending, startTransition] = useTransition();

  return (
    <div>
      <div className="mb-3 flex items-center justify-between">
        <h2 className="font-display text-[15px] font-semibold">Contacts</h2>
        <Button size="sm" variant="ghost" onClick={() => setShowForm((v) => !v)}>
          <Plus size={14} /> {showForm ? "Cancel" : "Add contact"}
        </Button>
      </div>

      {showForm && (
        <form
          action={(fd) => {
            startTransition(async () => {
              await createContact(companyId, fd);
              setShowForm(false);
            });
          }}
          className="mb-4 space-y-3 rounded-xl2 border border-line bg-canvas p-4"
        >
          <div className="grid grid-cols-2 gap-3">
            <div>
              <Label>Name *</Label>
              <Input name="name" required placeholder="Jane Doe" />
            </div>
            <div>
              <Label>Title</Label>
              <Input name="title" placeholder="VP Business Development" />
            </div>
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <Label>Email</Label>
              <Input name="email" type="email" placeholder="jane@example.com" />
            </div>
            <div>
              <Label>Phone</Label>
              <Input name="phone" placeholder="(555) 555-0100" />
            </div>
          </div>
          <div>
            <Label>LinkedIn URL</Label>
            <Input name="linkedin_url" placeholder="linkedin.com/in/..." />
          </div>
          <label className="flex items-center gap-2 text-[13px] text-ink-muted">
            <input type="checkbox" name="is_primary" className="rounded" />
            Primary contact
          </label>
          <Button type="submit" size="sm" disabled={isPending}>
            Save contact
          </Button>
        </form>
      )}

      {contacts.length === 0 ? (
        <p className="text-[13px] text-ink-muted">No contacts yet.</p>
      ) : (
        <ul className="space-y-3">
          {contacts.map((c) => (
            <li key={c.id} className="flex items-start justify-between rounded-xl2 border border-line bg-white p-3.5">
              <div>
                <div className="flex items-center gap-2">
                  <span className="font-medium text-[13.5px]">{c.name}</span>
                  {c.is_primary && (
                    <Badge color="indigo">
                      <Star size={10} /> Primary
                    </Badge>
                  )}
                </div>
                {c.title && <div className="text-[12.5px] text-ink-muted">{c.title}</div>}
                <div className="mt-1 space-y-0.5 text-[12.5px] text-ink-muted">
                  {c.email && <div>{c.email}</div>}
                  {c.phone && <div>{c.phone}</div>}
                </div>
              </div>
              <button
                onClick={() => startTransition(() => deleteContact(companyId, c.id))}
                className="text-ink-faint hover:text-coral"
                aria-label="Delete contact"
              >
                <Trash2 size={15} />
              </button>
            </li>
          ))}
        </ul>
      )}
    </div>
  );
}
