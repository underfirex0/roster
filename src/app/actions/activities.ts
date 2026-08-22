"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";
import type { ActivityType } from "@/lib/types";

export async function createActivity(companyId: string, formData: FormData) {
  const supabase = createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  const payload = {
    company_id: companyId,
    contact_id: (formData.get("contact_id") as string) || null,
    type: (formData.get("type") as ActivityType) || "note",
    subject: (formData.get("subject") as string) || null,
    notes: (formData.get("notes") as string) || null,
    activity_date: (formData.get("activity_date") as string) || new Date().toISOString().slice(0, 10),
    created_by: user?.id ?? null,
  };

  const { error } = await supabase.from("activities").insert(payload);
  if (error) throw new Error(error.message);

  revalidatePath(`/companies/${companyId}`);
  revalidatePath("/dashboard");
}

export async function deleteActivity(companyId: string, activityId: string) {
  const supabase = createClient();
  const { error } = await supabase.from("activities").delete().eq("id", activityId);
  if (error) throw new Error(error.message);

  revalidatePath(`/companies/${companyId}`);
}
