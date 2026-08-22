import type { OutreachStatus, Priority, ActivityType } from "./types";

export const STATUS_OPTIONS: { value: OutreachStatus; label: string }[] = [
  { value: "not_contacted", label: "Not Contacted" },
  { value: "researching", label: "Researching Contact" },
  { value: "attempted", label: "Attempted - No Response" },
  { value: "contacted", label: "Contacted" },
  { value: "responded", label: "Responded" },
  { value: "meeting_scheduled", label: "Meeting Scheduled" },
  { value: "teaming_discussion", label: "Teaming Discussion" },
  { value: "teaming_signed", label: "Teaming Agreement Signed" },
  { value: "declined", label: "Declined" },
  { value: "not_pursuing", label: "Not Pursuing" },
];

export const STATUS_LABEL: Record<OutreachStatus, string> = Object.fromEntries(
  STATUS_OPTIONS.map((o) => [o.value, o.label])
) as Record<OutreachStatus, string>;

// Columns shown on the pipeline board, in order. Terminal/closed-out statuses
// (declined, not_pursuing) are intentionally left off the board and are only
// visible via the Companies table filter, so the board stays focused on live work.
export const PIPELINE_COLUMNS: OutreachStatus[] = [
  "not_contacted",
  "researching",
  "attempted",
  "contacted",
  "responded",
  "meeting_scheduled",
  "teaming_discussion",
  "teaming_signed",
];

export const PRIORITY_OPTIONS: { value: Priority; label: string }[] = [
  { value: "higher", label: "Higher" },
  { value: "medium", label: "Medium" },
  { value: "lower", label: "Lower" },
];

export const ACTIVITY_TYPE_OPTIONS: { value: ActivityType; label: string }[] = [
  { value: "call", label: "Call" },
  { value: "email", label: "Email" },
  { value: "meeting", label: "Meeting" },
  { value: "linkedin", label: "LinkedIn" },
  { value: "note", label: "Note" },
];

export const CATEGORY_OPTIONS = [
  "Catering",
  "Lodging",
  "Housing",
  "Transport",
  "Logistics",
  "Security",
  "Medical",
  "IT/Comms",
  "Translation",
  "Construction",
  "Disaster Response",
  "Environmental",
  "Staffing",
  "Other",
];

export const CERTIFICATION_OPTIONS = [
  "SDVOSB",
  "HUBZone",
  "WOSB",
  "EDWOSB",
  "8(a)",
  "VOSB",
  "DVBE",
  "MBE",
];
