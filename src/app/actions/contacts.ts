"use server";

import { revalidatePath } from "next/cache";
import { createClient } from "@/lib/supabase/server";

export async function createContact(companyId: string, formData: FormData) {
  const supabase = createClient();

  const payload = {
    company_id: companyId,
    name: String(formData.get("name") ?? "").trim(),
    title: (formData.get("title") as string) || null,
    email: (formData.get("email") as string) || null,
    phone: (formData.get("phone") as string) || null,
    linkedin_url: (formData.get("linkedin_url") as string) || null,
    is_primary: formData.get("is_primary") === "on",
  };

  if (!payload.name) throw new Error("Contact name is required");

  const { error } = await supabase.from("contacts").insert(payload);
  if (error) throw new Error(error.message);

  revalidatePath(`/companies/${companyId}`);
}

export async function deleteContact(companyId: string, contactId: string) {
  const supabase = createClient();
  const { error } = await supabase.from("contacts").delete().eq("id", contactId);
  if (error) throw new Error(error.message);

  revalidatePath(`/companies/${companyId}`);
}
