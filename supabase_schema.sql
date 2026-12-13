-- GymFlow v1.2 — Supabase schema
-- Run this entire file in Supabase Dashboard > SQL Editor > New query.
-- Uses the authenticated Supabase user as the gym owner.
-- Each owner can access only rows belonging to their own gym.

create extension if not exists pgcrypto;

create table if not exists public.gyms (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null unique references auth.users(id) on delete cascade,
  name text not null default 'My Gym',
  created_at timestamptz not null default now()
);

create table if not exists public.members (
  id uuid primary key default gen_random_uuid(),
  gym_id uuid not null references public.gyms(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 80),
  phone text not null check (char_length(phone) between 5 and 20),
  plan text not null default 'Monthly',
  fee numeric(10,2) not null default 0 check (fee >= 0),
  start_date date not null default current_date,
  expiry_date date not null,
  notes text not null default '',
  created_at timestamptz not null default now(),
  unique (gym_id, id)
);

create index if not exists members_gym_expiry_idx on public.members(gym_id, expiry_date);
create index if not exists members_gym_name_idx on public.members(gym_id, name);

create table if not exists public.attendance (
  id uuid primary key default gen_random_uuid(),
  gym_id uuid not null references public.gyms(id) on delete cascade,
  member_id uuid not null,
  checked_in_at timestamptz not null default now(),
  attendance_date date generated always as ((checked_in_at at time zone 'Asia/Kolkata')::date) stored,
  unique (gym_id, member_id, attendance_date),
  foreign key (gym_id, member_id) references public.members(gym_id, id) on delete cascade
);
create index if not exists attendance_gym_date_idx on public.attendance(gym_id, attendance_date desc);

create table if not exists public.payments (
  id uuid primary key default gen_random_uuid(),
  gym_id uuid not null references public.gyms(id) on delete cascade,
  member_id uuid not null,
  amount numeric(10,2) not null check (amount > 0),
  method text not null default 'Cash' check (method in ('Cash','UPI','Card','Bank transfer')),
  paid_at timestamptz not null default now(),
  foreign key (gym_id, member_id) references public.members(gym_id, id) on delete cascade
);
create index if not exists payments_gym_paid_idx on public.payments(gym_id, paid_at desc);

alter table public.gyms enable row level security;
alter table public.members enable row level security;
alter table public.attendance enable row level security;
alter table public.payments enable row level security;

drop policy if exists "owner manages own gym" on public.gyms;
create policy "owner manages own gym" on public.gyms
for all to authenticated
using (owner_id = (select auth.uid()))
with check (owner_id = (select auth.uid()));

drop policy if exists "owner manages own members" on public.members;
create policy "owner manages own members" on public.members
for all to authenticated
using (exists (select 1 from public.gyms g where g.id = members.gym_id and g.owner_id = (select auth.uid())))
with check (exists (select 1 from public.gyms g where g.id = members.gym_id and g.owner_id = (select auth.uid())));

drop policy if exists "owner manages own attendance" on public.attendance;
create policy "owner manages own attendance" on public.attendance
for all to authenticated
using (exists (select 1 from public.gyms g where g.id = attendance.gym_id and g.owner_id = (select auth.uid())))
with check (exists (select 1 from public.gyms g where g.id = attendance.gym_id and g.owner_id = (select auth.uid())));

drop policy if exists "owner manages own payments" on public.payments;
create policy "owner manages own payments" on public.payments
for all to authenticated
using (exists (select 1 from public.gyms g where g.id = payments.gym_id and g.owner_id = (select auth.uid())))
with check (exists (select 1 from public.gyms g where g.id = payments.gym_id and g.owner_id = (select auth.uid())));

-- Remove default access for anonymous users; authenticated access is governed by RLS.
revoke all on public.gyms, public.members, public.attendance, public.payments from anon;
grant select, insert, update, delete on public.gyms, public.members, public.attendance, public.payments to authenticated;
