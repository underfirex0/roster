"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import type { OutreachStatus, Priority, CompanyRole } from "@/lib/types";

function splitList(value: FormDataEntryValue | null): string[] {
  if (!value) return [];
  return String(value)
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
}

export async function createCompany(formData: FormData) {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  const payload = {
    name: String(formData.get("name") ?? "").trim(),
    role: (formData.get("role") as CompanyRole) || "prime",
    website: (formData.get("website") as string) || null,
    phone: (formData.get("phone") as string) || null,
    email: (formData.get("email") as string) || null,
    hq_city: (formData.get("hq_city") as string) || null,
    hq_state: (formData.get("hq_state") as string) || null,
    categories: splitList(formData.get("categories")),
    certifications: splitList(formData.get("certifications")),
    size_flag: (formData.get("size_flag") as string) || null,
    priority: (formData.get("priority") as Priority) || "medium",
    notes: (formData.get("notes") as string) || null,
    source: (formData.get("source") as string) || null,
    created_by: user?.id ?? null,
  };

  if (!payload.name) {
    throw new Error("Company name is required");
  }

  const { data, error } = await supabase.from("companies").insert(payload).select("id").single();
  if (error) throw new Error(error.message);

  revalidatePath("/companies");
  revalidatePath("/pipeline");
  revalidatePath("/dashboard");
  redirect(`/companies/${data.id}`);
}

export async function updateCompany(id: string, formData: FormData) {
  const supabase = createClient();

  const payload = {
    name: String(formData.get("name") ?? "").trim(),
    role: (formData.get("role") as CompanyRole) || "prime",
    website: (formData.get("website") as string) || null,
    phone: (formData.get("phone") as string) || null,
    email: (formData.get("email") as string) || null,
    hq_city: (formData.get("hq_city") as string) || null,
    hq_state: (formData.get("hq_state") as string) || null,
    categories: splitList(formData.get("categories")),
    certifications: splitList(formData.get("certifications")),
    size_flag: (formData.get("size_flag") as string) || null,
    priority: (formData.get("priority") as Priority) || "medium",
    outreach_status: (formData.get("outreach_status") as OutreachStatus) || "not_contacted",
    next_action: (formData.get("next_action") as string) || null,
    next_action_date: (formData.get("next_action_date") as string) || null,
    notes: (formData.get("notes") as string) || null,
  };

  const { error } = await supabase.from("companies").update(payload).eq("id", id);
  if (error) throw new Error(error.message);

  revalidatePath("/companies");
  revalidatePath(`/companies/${id}`);
  revalidatePath("/pipeline");
  revalidatePath("/dashboard");
}

export async function updateCompanyStatus(id: string, status: OutreachStatus) {
  const supabase = createClient();
  const { error } = await supabase.from("companies").update({ outreach_status: status }).eq("id", id);
  if (error) throw new Error(error.message);

  revalidatePath("/companies");
  revalidatePath(`/companies/${id}`);
  revalidatePath("/pipeline");
  revalidatePath("/dashboard");
}

export async function deleteCompany(id: string) {
  const supabase = createClient();
  const { error } = await supabase.from("companies").delete().eq("id", id);
  if (error) throw new Error(error.message);

  revalidatePath("/companies");
  revalidatePath("/pipeline");
  revalidatePath("/dashboard");
  redirect("/companies");
}
