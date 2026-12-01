-- Vishva Mitra MVP database schema for Supabase (PostgreSQL)
-- Run in Supabase SQL Editor. Review policies before production.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  phone text,
  village text not null,
  taluka text not null check (taluka in ('ભાભર','વાવ','અન્ય')),
  preferred_language text not null default 'gu',
  created_at timestamptz not null default now()
);

create table if not exists public.service_requests (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references auth.users(id) on delete set null,
  customer_name text not null,
  phone text not null,
  village text not null,
  taluka text not null,
  service_type text not null,
  description text,
  document_paths text[] not null default '{}',
  status text not null default 'નવો' check (status in ('નવો','ચકાસણીમાં','પેમેન્ટ બાકી','પ્રક્રિયામાં','પૂર્ણ','રદ')),
  quoted_fee numeric(10,2),
  payment_status text not null default 'બાકી' check (payment_status in ('બાકી','ચકાસાયેલ','પરત')),
  receipt_path text,
  consent_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.crop_cases (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references auth.users(id) on delete set null,
  customer_name text not null,
  phone text not null,
  village text not null,
  crop_name text not null,
  symptoms text,
  photo_paths text[] not null default '{}',
  voice_path text,
  assigned_expert text,
  expert_reply text,
  status text not null default 'નવો' check (status in ('નવો','નિષ્ણાતને મોકલ્યો','જવાબ તૈયાર','પૂર્ણ')),
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name_gu text not null,
  category text not null,
  brand text,
  pack_size text,
  price numeric(10,2),
  stock_qty integer not null default 0,
  supplier_name text,
  licence_verified boolean not null default false,
  active boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_id uuid references auth.users(id) on delete set null,
  customer_name text not null,
  phone text not null,
  village text not null,
  taluka text not null,
  order_items jsonb not null default '[]',
  subtotal numeric(10,2) not null default 0,
  delivery_fee numeric(10,2) not null default 0,
  total numeric(10,2) not null default 0,
  payment_method text not null default 'COD',
  payment_status text not null default 'બાકી',
  order_status text not null default 'નવો',
  created_at timestamptz not null default now()
);

create table if not exists public.mandi_rates (
  id uuid primary key default gen_random_uuid(),
  market_name text not null,
  crop_name text not null,
  min_price numeric(10,2),
  max_price numeric(10,2),
  modal_price numeric(10,2),
  unit text not null default 'પ્રતિ ક્વિન્ટલ',
  source_name text not null,
  source_url text,
  observed_at timestamptz not null,
  verified_by text,
  created_at timestamptz not null default now()
);

create table if not exists public.farmer_listings (
  id uuid primary key default gen_random_uuid(),
  farmer_id uuid references auth.users(id) on delete set null,
  farmer_name text not null,
  phone text not null,
  village text not null,
  product_name text not null,
  quantity numeric(12,2) not null,
  unit text not null,
  asking_price numeric(10,2),
  quality_details text,
  photo_paths text[] not null default '{}',
  status text not null default 'ચકાસણી બાકી',
  created_at timestamptz not null default now()
);

-- Enable RLS. Do not expose private customer documents publicly.
alter table public.profiles enable row level security;
alter table public.service_requests enable row level security;
alter table public.crop_cases enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.mandi_rates enable row level security;
alter table public.farmer_listings enable row level security;

-- Example policies: signed-in users can read/update only their own profile.
create policy "profile read own" on public.profiles
for select to authenticated using (auth.uid() = id);
create policy "profile update own" on public.profiles
for update to authenticated using (auth.uid() = id);

-- Public read-only market rates and active products.
create policy "public read rates" on public.mandi_rates
for select to anon, authenticated using (true);
create policy "public read active products" on public.products
for select to anon, authenticated using (active = true);

-- IMPORTANT:
-- Do not add public insert/select policies to service_requests, crop_cases or orders.
-- Add authenticated owner/admin policies only after implementing verified identity,
-- admin roles, storage policies and server-side validation.
-- Never put Supabase service_role key in browser code.
