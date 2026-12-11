-- Crust & Co. Pizzeria: database tables for Supabase
-- Run this once in Supabase: Dashboard > SQL Editor > New query > paste > Run.
-- It is safe to run again: it only creates what is missing.

-- ---------- Orders from the cart ----------
create table if not exists public.orders (
  id           bigint generated always as identity primary key,
  created_at   timestamptz not null default now(),
  order_no     text not null check (char_length(order_no) between 3 and 20),
  mode         text not null check (mode in ('pickup', 'delivery')),
  items        jsonb not null check (jsonb_typeof(items) = 'array' and jsonb_array_length(items) between 1 and 50),
  subtotal     numeric(10,2) not null check (subtotal >= 0),
  delivery_fee numeric(10,2) not null default 0 check (delivery_fee >= 0),
  tax          numeric(10,2) not null check (tax >= 0),
  total        numeric(10,2) not null check (total >= 0 and total < 5000),
  status       text not null default 'received'
);

-- ---------- Catering quote requests ----------
create table if not exists public.catering_requests (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text not null check (char_length(name) between 1 and 100),
  phone       text not null check (char_length(phone) between 5 and 30),
  event_date  date not null,
  guests      int  not null check (guests between 10 and 300),
  location    text not null check (char_length(location) <= 60),
  notes       text check (char_length(notes) <= 2000)
);

-- ---------- Customer reviews ----------
create table if not exists public.reviews (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  name        text not null check (char_length(name) between 1 and 60),
  location    text not null check (char_length(location) <= 40),
  rating      int  not null check (rating between 1 and 5),
  body        text not null check (char_length(body) between 10 and 1500),
  approved    boolean not null default true   -- set to false in the Table Editor to hide a review
);

-- ---------- Security (Row Level Security) ----------
-- The website uses the public "anon" key. With these rules visitors can:
--   * add orders, catering requests and reviews
--   * read approved reviews only
-- They can NOT read orders or catering requests (those hold names and phone numbers),
-- and can NOT change or delete anything. You see everything in the Supabase dashboard.
alter table public.orders            enable row level security;
alter table public.catering_requests enable row level security;
alter table public.reviews           enable row level security;

drop policy if exists "Visitors can place orders" on public.orders;
create policy "Visitors can place orders" on public.orders
  for insert to anon with check (status = 'received');

drop policy if exists "Visitors can request catering" on public.catering_requests;
create policy "Visitors can request catering" on public.catering_requests
  for insert to anon with check (event_date >= current_date);

drop policy if exists "Visitors can post reviews" on public.reviews;
create policy "Visitors can post reviews" on public.reviews
  for insert to anon with check (approved = true);

drop policy if exists "Anyone can read approved reviews" on public.reviews;
create policy "Anyone can read approved reviews" on public.reviews
  for select to anon using (approved = true);

-- Table privileges for the anon role (RLS above still applies row by row)
revoke all on public.orders, public.catering_requests, public.reviews from anon;
grant insert on public.orders, public.catering_requests, public.reviews to anon;
grant select (name, location, rating, body, created_at, approved) on public.reviews to anon;
