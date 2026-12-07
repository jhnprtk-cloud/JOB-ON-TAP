-- OPTIONAL production starting point for Supabase.
-- Review and test RLS policies before using with real personal data.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  country text,
  preferred_location text,
  experience_level text,
  skills text[] default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.jobs (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  company_name text not null,
  country text,
  location_type text,
  employment_type text,
  salary_text text,
  description text,
  requirements text,
  apply_url text not null,
  source_name text,
  source_url text,
  verified_at timestamptz,
  expires_at timestamptz,
  status text not null default 'pending' check (status in ('pending','published','rejected','expired')),
  created_at timestamptz not null default now()
);

create table if not exists public.saved_jobs (
  user_id uuid references auth.users(id) on delete cascade,
  job_id uuid references public.jobs(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, job_id)
);

create table if not exists public.applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  job_id uuid references public.jobs(id) on delete set null,
  status text not null default 'saved',
  notes text,
  applied_at timestamptz,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.jobs enable row level security;
alter table public.saved_jobs enable row level security;
alter table public.applications enable row level security;

-- Users may read/update only their own profile.
create policy "profile select own" on public.profiles for select using (auth.uid() = id);
create policy "profile insert own" on public.profiles for insert with check (auth.uid() = id);
create policy "profile update own" on public.profiles for update using (auth.uid() = id);

-- Public visitors can only see published, non-expired jobs.
create policy "public read published jobs" on public.jobs for select
  using (status = 'published' and (expires_at is null or expires_at > now()));

create policy "saved jobs own rows" on public.saved_jobs for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "applications own rows" on public.applications for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Admin job moderation must be implemented using a secure server-side role check.
-- Do not grant public visitors permission to publish jobs.
