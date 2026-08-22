# Roster — Outreach CRM

Track, prioritize, and cold-reach the companies you want to partner with:
company profiles, contacts, an activity log, and a status pipeline
(Not Contacted → Contacted → Responded → Meeting Scheduled → Teaming Agreement Signed).

Built with Next.js 14, Supabase (Postgres + Auth), and Tailwind. Seeded with
the 66 WEXMAC TITUS prime contractors already researched.

---

## 1. Create the Supabase project

1. Go to [supabase.com](https://supabase.com) → **New Project**. Pick any name/region, set a database password (save it somewhere).
2. Wait ~2 minutes for it to finish provisioning.
3. In the left sidebar go to **Project Settings → API**. Copy two values — you'll need them in step 3:
   - **Project URL**
   - **anon public** key

## 2. Run the database migration

1. In the Supabase dashboard, open **SQL Editor → New query**.
2. Paste the entire contents of `supabase/migrations/0001_init.sql` and click **Run**.
   This creates all tables, enums, and security policies.
3. Optional but recommended — load the real WEXMAC company data:
   open a new query, paste the entire contents of `supabase/seed.sql`, and run it.
   This inserts 66 companies with real contact info already researched.

## 3. Configure environment variables locally

```bash
cp .env.local.example .env.local
```

Open `.env.local` and paste in the Project URL and anon key from step 1:

```
NEXT_PUBLIC_SUPABASE_URL=https://your-project-ref.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-public-key
```

## 4. Run it locally (optional, to try before deploying)

```bash
npm install
npm run dev
```

Open http://localhost:3000 — you'll land on the login page. Click
"Need an account? Sign up", create your account with any email/password,
then check that email inbox and click the confirmation link Supabase sends
(or, faster for personal use: in the Supabase dashboard go to
**Authentication → Providers → Email** and turn off "Confirm email" before
signing up, so you can log in immediately).

## 5. Push to GitHub

```bash
cd roster
git init
git add .
git commit -m "Initial commit: Roster CRM"
```

Create a new empty repository on [github.com/new](https://github.com/new)
(don't initialize it with a README), then:

```bash
git remote add origin https://github.com/YOUR-USERNAME/roster.git
git branch -M main
git push -u origin main
```

## 6. Deploy on Vercel

1. Go to [vercel.com/new](https://vercel.com/new) and import the GitHub repo you just pushed.
2. Vercel auto-detects Next.js — leave the build settings as default.
3. Before clicking Deploy, open **Environment Variables** and add the same two values from step 3:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
4. Click **Deploy**. In about a minute you'll get a live URL.

## 7. Add your team

Anyone who needs access signs up on the `/login` page with their own email —
every signed-up user can see and edit the whole roster (this is a small
internal team tool, not a multi-tenant product, so permissions are
intentionally simple: authenticated = full access).

---

## What's in here

```
src/app/(app)/dashboard      Portfolio KPIs, funnel, upcoming next actions
src/app/(app)/companies      Company list — search, filter by status/priority
src/app/(app)/companies/[id] Company profile, contacts, activity log
src/app/(app)/pipeline       Kanban-style board by outreach status
src/app/(app)/settings       Account info, reference tag lists
src/app/actions/*            Server actions — all the create/update/delete logic
supabase/migrations          Database schema
supabase/seed.sql            Real WEXMAC company data, ready to import
```

## Notes on scope

This is deliberately just the CRM half — finding, tracking, and cold-reaching
companies. It does not include contract/PWS management; that's a separate,
later system once a partner relationship is actually in place, by design.

## Known advisory

`npm audit` will flag two `postcss` advisories nested inside Next.js's own
build tooling (source-map path traversal — a build-time/dev concern, not a
runtime risk in the deployed app). Fixing it requires a major Next.js version
bump; left as-is for now to keep the shipped app stable and tested.
