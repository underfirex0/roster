"use client";

import { useTransition } from "react";
import { useRouter } from "next/navigation";
import { updateCompanyStatus } from "@/app/actions/companies";
import { STATUS_OPTIONS } from "@/lib/constants";
import { cn } from "@/lib/utils";
import type { OutreachStatus } from "@/lib/types";

export function QuickStatusSelect({
  companyId,
  value,
  className,
}: {
  companyId: string;
  value: OutreachStatus;
  className?: string;
}) {
  const router = useRouter();
  const [isPending, startTransition] = useTransition();

  return (
    <select
      defaultValue={value}
      disabled={isPending}
      onChange={(e) => {
        const next = e.target.value as OutreachStatus;
        startTransition(async () => {
          await updateCompanyStatus(companyId, next);
          router.refresh();
        });
      }}
      className={cn(
        "rounded-full border border-line bg-white px-3 py-1.5 font-mono text-[12px] font-medium text-ink focus:border-indigo focus:outline-none disabled:opacity-60",
        className
      )}
    >
      {STATUS_OPTIONS.map((s) => (
        <option key={s.value} value={s.value}>
          {s.label}
        </option>
      ))}
    </select>
  );
}
