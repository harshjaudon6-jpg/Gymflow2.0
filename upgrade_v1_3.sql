-- GymFlow v1.3 upgrade. Run once in Supabase SQL Editor.
-- Adds gym contact details used on printed receipts.
alter table public.gyms add column if not exists phone text not null default '';
alter table public.gyms add column if not exists address text not null default '';
alter table public.gyms add column if not exists logo_url text not null default '';
