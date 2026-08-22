"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import { createClient } from "@/lib/supabase/client";
import { Button } from "@/components/ui/Button";
import { Input, Label } from "@/components/ui/Field";
import { Card } from "@/components/ui/Card";

export default function LoginPage() {
  const router = useRouter();
  const supabase = createClient();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [mode, setMode] = useState<"sign_in" | "sign_up">("sign_in");
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [info, setInfo] = useState<string | null>(null);

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    setInfo(null);
    setLoading(true);

    if (mode === "sign_in") {
      const { error } = await supabase.auth.signInWithPassword({ email, password });
      if (error) {
        setError(error.message);
        setLoading(false);
        return;
      }
      router.push("/dashboard");
      router.refresh();
    } else {
      const { error } = await supabase.auth.signUp({ email, password });
      if (error) {
        setError(error.message);
        setLoading(false);
        return;
      }
      setInfo("Account created. Check your email to confirm, then sign in.");
      setMode("sign_in");
      setLoading(false);
    }
  }

  return (
    <div className="flex min-h-screen items-center justify-center bg-canvas px-4">
      <div className="w-full max-w-sm">
        <div className="mb-8 flex items-center justify-center gap-2">
          <span className="h-2.5 w-2.5 rounded-full bg-indigo shadow-[0_0_0_4px_theme(colors.indigo.tint)]" />
          <span className="font-display text-[19px] font-semibold">Roster</span>
        </div>

        <Card className="p-7">
          <h1 className="mb-1 font-display text-[20px] font-semibold">
            {mode === "sign_in" ? "Sign in" : "Create an account"}
          </h1>
          <p className="mb-6 text-[13.5px] text-ink-muted">
            {mode === "sign_in"
              ? "Welcome back to your outreach roster."
              : "Set a password to get started."}
          </p>

          <form onSubmit={handleSubmit} className="space-y-4">
            <div>
              <Label>Email</Label>
              <Input
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="you@company.com"
              />
            </div>
            <div>
              <Label>Password</Label>
              <Input
                type="password"
                required
                minLength={6}
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="••••••••"
              />
            </div>

            {error && (
              <p className="rounded-xl2 bg-coral-tint px-3 py-2 text-[13px] text-coral">{error}</p>
            )}
            {info && (
              <p className="rounded-xl2 bg-teal-tint px-3 py-2 text-[13px] text-teal">{info}</p>
            )}

            <Button type="submit" disabled={loading} className="w-full">
              {loading ? "Please wait…" : mode === "sign_in" ? "Sign in" : "Create account"}
            </Button>
          </form>

          <button
            onClick={() => {
              setMode(mode === "sign_in" ? "sign_up" : "sign_in");
              setError(null);
              setInfo(null);
            }}
            className="mt-5 w-full text-center text-[13px] text-ink-muted hover:text-ink"
          >
            {mode === "sign_in" ? "Need an account? Sign up" : "Already have an account? Sign in"}
          </button>
        </Card>
      </div>
    </div>
  );
}
