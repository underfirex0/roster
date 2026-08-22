import { Badge } from "@/components/ui/Card";
import { STATUS_LABEL } from "@/lib/constants";
import type { OutreachStatus, Priority } from "@/lib/types";

const STATUS_COLOR: Record<OutreachStatus, "indigo" | "teal" | "gold" | "coral" | "gray"> = {
  not_contacted: "gray",
  researching: "gray",
  attempted: "gold",
  contacted: "indigo",
  responded: "indigo",
  meeting_scheduled: "teal",
  teaming_discussion: "teal",
  teaming_signed: "teal",
  declined: "coral",
  not_pursuing: "coral",
};

export function StatusBadge({ status }: { status: OutreachStatus }) {
  return <Badge color={STATUS_COLOR[status]}>{STATUS_LABEL[status]}</Badge>;
}

const PRIORITY_COLOR: Record<Priority, "indigo" | "teal" | "gray"> = {
  higher: "indigo",
  medium: "gray",
  lower: "gray",
};

const PRIORITY_LABEL: Record<Priority, string> = {
  higher: "Higher",
  medium: "Medium",
  lower: "Lower",
};

export function PriorityBadge({ priority }: { priority: Priority }) {
  return <Badge color={PRIORITY_COLOR[priority]}>{PRIORITY_LABEL[priority]}</Badge>;
}
