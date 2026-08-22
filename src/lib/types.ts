export type OutreachStatus =
  | "not_contacted"
  | "researching"
  | "attempted"
  | "contacted"
  | "responded"
  | "meeting_scheduled"
  | "teaming_discussion"
  | "teaming_signed"
  | "declined"
  | "not_pursuing";

export type Priority = "higher" | "medium" | "lower";
export type CompanyRole = "vendor" | "prime" | "both";
export type ActivityType = "call" | "email" | "meeting" | "linkedin" | "note";

export interface Company {
  id: string;
  name: string;
  role: CompanyRole;
  website: string | null;
  phone: string | null;
  email: string | null;
  hq_city: string | null;
  hq_state: string | null;
  hq_country: string | null;
  categories: string[];
  certifications: string[];
  size_flag: string | null;
  priority: Priority;
  outreach_status: OutreachStatus;
  next_action: string | null;
  next_action_date: string | null;
  notes: string | null;
  source: string | null;
  created_at: string;
  updated_at: string;
}

export interface Contact {
  id: string;
  company_id: string;
  name: string;
  title: string | null;
  email: string | null;
  phone: string | null;
  linkedin_url: string | null;
  is_primary: boolean;
  created_at: string;
}

export interface Activity {
  id: string;
  company_id: string;
  contact_id: string | null;
  type: ActivityType;
  subject: string | null;
  notes: string | null;
  activity_date: string;
  created_at: string;
}
