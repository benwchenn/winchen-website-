-- Run this in Supabase Dashboard > SQL Editor.
-- First create a Storage bucket named "portfolio" and set it to PUBLIC.
-- Create one Auth user for benwchenn@gmail.com in Authentication > Users.
-- Disable public sign-ups in Authentication settings after creating your admin user.

create table if not exists public.portfolio (
  id uuid primary key default gen_random_uuid(),
  image_path text not null,
  image_url text not null,
  category text not null check (category in ('christmas','permanent')),
  caption text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists public.quote_requests (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  email text default '',
  town text default '',
  service text not null,
  timing text default '',
  details text default '',
  created_at timestamptz not null default now()
);

alter table public.portfolio enable row level security;
alter table public.quote_requests enable row level security;

drop policy if exists "Public can view portfolio" on public.portfolio;
create policy "Public can view portfolio" on public.portfolio for select using (true);

drop policy if exists "WINCHEN admin can manage portfolio" on public.portfolio;
create policy "WINCHEN admin can manage portfolio" on public.portfolio
for all to authenticated
using ((auth.jwt()->>'email') = 'benwchenn@gmail.com')
with check ((auth.jwt()->>'email') = 'benwchenn@gmail.com');

drop policy if exists "Public can submit quote requests" on public.quote_requests;
create policy "Public can submit quote requests" on public.quote_requests
for insert to anon, authenticated with check (true);

drop policy if exists "WINCHEN admin can read quote requests" on public.quote_requests;
create policy "WINCHEN admin can read quote requests" on public.quote_requests
for select to authenticated using ((auth.jwt()->>'email') = 'benwchenn@gmail.com');

-- Storage: public can view portfolio images; only the WINCHEN admin can upload/delete.
drop policy if exists "Public can view portfolio images" on storage.objects;
create policy "Public can view portfolio images" on storage.objects
for select using (bucket_id = 'portfolio');

drop policy if exists "WINCHEN admin can upload portfolio images" on storage.objects;
create policy "WINCHEN admin can upload portfolio images" on storage.objects
for insert to authenticated with check (
  bucket_id = 'portfolio' and (auth.jwt()->>'email') = 'benwchenn@gmail.com'
);

drop policy if exists "WINCHEN admin can delete portfolio images" on storage.objects;
create policy "WINCHEN admin can delete portfolio images" on storage.objects
for delete to authenticated using (
  bucket_id = 'portfolio' and (auth.jwt()->>'email') = 'benwchenn@gmail.com'
);


-- Seed the four bundled completed projects so the online gallery starts with the
-- same photos as the static site. These images are hosted by GitHub Pages.
insert into public.portfolio (image_path, image_url, category, caption)
select 'bundled/holiday-red-roofline.webp',
       'https://winchenlighting.com/images/portfolio/holiday-red-roofline.webp',
       'christmas', 'Bold Holiday Roofline'
where not exists (select 1 from public.portfolio where caption = 'Bold Holiday Roofline');

insert into public.portfolio (image_path, image_url, category, caption)
select 'bundled/color-changing-roofline.webp',
       'https://winchenlighting.com/images/portfolio/color-changing-roofline.webp',
       'permanent', 'Color-Changing Exterior'
where not exists (select 1 from public.portfolio where caption = 'Color-Changing Exterior');

insert into public.portfolio (image_path, image_url, category, caption)
select 'bundled/warm-white-roofline.webp',
       'https://winchenlighting.com/images/portfolio/warm-white-roofline.webp',
       'christmas', 'Warm White Roofline'
where not exists (select 1 from public.portfolio where caption = 'Warm White Roofline');

insert into public.portfolio (image_path, image_url, category, caption)
select 'bundled/home-exterior-lighting.webp',
       'https://winchenlighting.com/images/portfolio/home-exterior-lighting.webp',
       'christmas', 'Classic Exterior Display'
where not exists (select 1 from public.portfolio where caption = 'Classic Exterior Display');
