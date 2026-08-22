-- Roster: cold-outreach CRM schema
-- Run this once against your Supabase project (SQL Editor, or `supabase db push`).

create extension if not exists "pgcrypto";

-- ---------------------------------------------------------------------------
-- Enums
-- ---------------------------------------------------------------------------
do $$ begin
  create type company_role as enum ('vendor', 'prime', 'both');
exception when duplicate_object then null; end $$;

do $$ begin
  create type outreach_status as enum (
    'not_contacted', 'researching', 'attempted', 'contacted', 'responded',
    'meeting_scheduled', 'teaming_discussion', 'teaming_signed', 'declined', 'not_pursuing'
  );
exception when duplicate_object then null; end $$;

do $$ begin
  create type priority_level as enum ('higher', 'medium', 'lower');
exception when duplicate_object then null; end $$;

do $$ begin
  create type activity_type as enum ('call', 'email', 'meeting', 'linkedin', 'note');
exception when duplicate_object then null; end $$;

-- ---------------------------------------------------------------------------
-- Profiles (mirrors auth.users, one row per team member)
-- ---------------------------------------------------------------------------
create table if not exists profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  email text,
  created_at timestamptz not null default now()
);

-- Auto-create a profile row whenever a new auth user signs up
create or replace function handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email, full_name)
  values (new.id, new.email, coalesce(new.raw_user_meta_data->>'full_name', new.email));
  return new;
end;
$$ language plpgsql security definer;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure handle_new_user();

-- ---------------------------------------------------------------------------
-- Companies
-- ---------------------------------------------------------------------------
create table if not exists companies (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  role company_role not null default 'prime',
  website text,
  phone text,
  email text,
  hq_city text,
  hq_state text,
  hq_country text default 'USA',
  categories text[] not null default '{}',
  certifications text[] not null default '{}',
  size_flag text,                -- e.g. "Small business", "Public company"
  priority priority_level not null default 'medium',
  outreach_status outreach_status not null default 'not_contacted',
  next_action text,
  next_action_date date,
  notes text,
  source text,                    -- where this lead came from
  created_by uuid references profiles(id),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists companies_status_idx on companies (outreach_status);
create index if not exists companies_priority_idx on companies (priority);
create index if not exists companies_name_idx on companies using gin (to_tsvector('english', name));

-- ---------------------------------------------------------------------------
-- Contacts (people at a company)
-- ---------------------------------------------------------------------------
create table if not exists contacts (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references companies(id) on delete cascade,
  name text not null,
  title text,
  email text,
  phone text,
  linkedin_url text,
  is_primary boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists contacts_company_idx on contacts (company_id);

-- ---------------------------------------------------------------------------
-- Activities (the outreach log — every call/email/meeting/note)
-- ---------------------------------------------------------------------------
create table if not exists activities (
  id uuid primary key default gen_random_uuid(),
  company_id uuid not null references companies(id) on delete cascade,
  contact_id uuid references contacts(id) on delete set null,
  type activity_type not null default 'note',
  subject text,
  notes text,
  activity_date date not null default current_date,
  created_by uuid references profiles(id),
  created_at timestamptz not null default now()
);

create index if not exists activities_company_idx on activities (company_id);
create index if not exists activities_date_idx on activities (activity_date desc);

-- ---------------------------------------------------------------------------
-- updated_at trigger for companies
-- ---------------------------------------------------------------------------
create or replace function set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

drop trigger if exists companies_set_updated_at on companies;
create trigger companies_set_updated_at
  before update on companies
  for each row execute procedure set_updated_at();

-- ---------------------------------------------------------------------------
-- Row Level Security
-- Simple model for a small internal team: any authenticated user can read
-- and write everything. Tighten later with per-owner policies if needed.
-- ---------------------------------------------------------------------------
alter table profiles enable row level security;
alter table companies enable row level security;
alter table contacts enable row level security;
alter table activities enable row level security;

drop policy if exists "profiles_select_all" on profiles;
create policy "profiles_select_all" on profiles for select using (auth.role() = 'authenticated');
drop policy if exists "profiles_update_own" on profiles;
create policy "profiles_update_own" on profiles for update using (auth.uid() = id);

drop policy if exists "companies_all" on companies;
create policy "companies_all" on companies for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

drop policy if exists "contacts_all" on contacts;
create policy "contacts_all" on contacts for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

drop policy if exists "activities_all" on activities;
create policy "activities_all" on activities for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');
