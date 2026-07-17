-- Full from-scratch Supabase setup for the uniswapnew app.
-- Safe to run on a brand-new Supabase project (idempotent: everything uses
-- IF NOT EXISTS, so re-running it is harmless).
--
-- Creates the 4 tables the app talks to (ads, clubs, roommates, users),
-- including the extra columns needed by the Firebase -> Supabase migration
-- that had no Firestore equivalent before:
--   ads.likes            <- Firestore ad.likes (list of user doc refs)
--   ads.name             <- Firestore ad.name (poster display name)
--   users.display_name   <- Firestore users.displayName
--   users.photo_url      <- Firestore users.photoUrl
--   users.phone_number   <- Firestore users.phoneNumber
--
-- Also enables Row Level Security with permissive policies so the app
-- (using the anon key + Supabase Auth) can read/write immediately.
-- Tighten these policies before shipping to production.

create extension if not exists pgcrypto;

-- storage -------------------------------------------------------------------
-- The Create Ad screen uploads photos to this bucket.  Without the bucket and
-- object policies, Storage returns a 404/403 even though the database tables
-- are configured correctly.
insert into storage.buckets (id, name, public)
values ('post-images', 'post-images', true)
on conflict (id) do update set public = excluded.public;

drop policy if exists "post_images_select_all" on storage.objects;
create policy "post_images_select_all" on storage.objects
  for select using (bucket_id = 'post-images');

drop policy if exists "post_images_insert_authenticated" on storage.objects;
create policy "post_images_insert_authenticated" on storage.objects
  for insert to authenticated with check (bucket_id = 'post-images');

drop policy if exists "post_images_delete_own" on storage.objects;
create policy "post_images_delete_own" on storage.objects
  for delete to authenticated
  using (bucket_id = 'post-images' and owner_id = auth.uid()::text);

-- users -----------------------------------------------------------------
create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  uid text unique,
  email text,
  display_name text,
  photo_url text,
  phone_number text,
  data jsonb,
  created_at timestamptz not null default now()
);

alter table users enable row level security;

drop policy if exists "users_select_all" on users;
create policy "users_select_all" on users for select using (true);

drop policy if exists "users_insert_own" on users;
create policy "users_insert_own" on users for insert with check (true);

drop policy if exists "users_update_own" on users;
create policy "users_update_own" on users for update using (auth.uid()::text = uid);

-- clubs -------------------------------------------------------------------
create table if not exists clubs (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text,
  description text,
  head text,
  mail text,
  contact text,
  members int
);

alter table clubs enable row level security;

drop policy if exists "clubs_select_all" on clubs;
create policy "clubs_select_all" on clubs for select using (true);

drop policy if exists "clubs_insert_authenticated" on clubs;
create policy "clubs_insert_authenticated" on clubs for insert with check (auth.role() = 'authenticated');

drop policy if exists "clubs_update_authenticated" on clubs;
create policy "clubs_update_authenticated" on clubs for update using (auth.role() = 'authenticated');

-- roommates -----------------------------------------------------------------
create table if not exists roommates (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  location text not null,
  budget int,
  imageurl text
);

alter table roommates enable row level security;

drop policy if exists "roommates_select_all" on roommates;
create policy "roommates_select_all" on roommates for select using (true);

drop policy if exists "roommates_insert_authenticated" on roommates;
create policy "roommates_insert_authenticated" on roommates for insert with check (auth.role() = 'authenticated');

drop policy if exists "roommates_update_authenticated" on roommates;
create policy "roommates_update_authenticated" on roommates for update using (auth.role() = 'authenticated');

-- ads -----------------------------------------------------------------------
create table if not exists ads (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  price int,
  location text,
  contact_number text,
  user_id text,
  photo_url text,
  posted_at timestamptz not null default now(),
  likes text[] default '{}',
  name text
);

alter table ads enable row level security;

drop policy if exists "ads_select_all" on ads;
create policy "ads_select_all" on ads for select using (true);

drop policy if exists "ads_insert_authenticated" on ads;
create policy "ads_insert_authenticated" on ads for insert with check (auth.role() = 'authenticated');

drop policy if exists "ads_update_own" on ads;
create policy "ads_update_own" on ads for update using (auth.uid()::text = user_id);

-- If any of these tables already existed from an earlier version of the
-- app, these no-op on a fresh project but backfill columns on an existing
-- one:
alter table ads add column if not exists likes text[] default '{}';
alter table ads add column if not exists name text;
alter table users add column if not exists display_name text;
alter table users add column if not exists photo_url text;
alter table users add column if not exists phone_number text;
