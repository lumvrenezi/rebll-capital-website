-- Private portal starter schema; not used or deployed by the public website.
-- Review all access policies before connecting real member or financial data.
create table if not exists public.member_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  role text not null default 'member' check (role in ('chairperson','secretary','member')),
  created_at timestamptz not null default now()
);
create table if not exists public.member_contributions (
  id bigint generated always as identity primary key,
  member_id uuid not null references public.member_profiles(id) on delete restrict,
  contribution_date date not null,
  amount_eur numeric(12,2) not null check (amount_eur >= 0),
  note text,
  created_at timestamptz not null default now()
);
create table if not exists public.meeting_records (
  id bigint generated always as identity primary key,
  meeting_date date not null,
  title text not null,
  summary text,
  document_url text,
  created_at timestamptz not null default now()
);
alter table public.member_profiles enable row level security;
alter table public.member_contributions enable row level security;
alter table public.meeting_records enable row level security;
-- Authenticated members can read member directory and contribution records.
create policy "authenticated members read profiles" on public.member_profiles for select to authenticated using (true);
create policy "authenticated members read contributions" on public.member_contributions for select to authenticated using (true);
create policy "authenticated members read meetings" on public.meeting_records for select to authenticated using (true);
-- Only the member themself can read/update their profile row.
create policy "members update own profile" on public.member_profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
-- No browser-side inserts/updates/deletes for financial records by default.
-- Add narrowly scoped policies only after the association has approved responsibilities.
