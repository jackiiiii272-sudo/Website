-- Run this in SQL Editor of your NEW Supabase project.
create table if not exists public.videos (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) between 1 and 140),
  description text not null default '',
  video_url text not null,
  thumbnail_url text,
  is_published boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.site_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

-- API privileges: RLS policies below still decide which rows each role can access.
grant usage on schema public to anon, authenticated;
grant select on public.videos to anon, authenticated;
grant insert, update, delete on public.videos to authenticated;

alter table public.videos enable row level security;
alter table public.site_admins enable row level security;

create or replace function public.is_site_admin()
returns boolean language sql stable security definer
set search_path = '' as $$
  select exists (
    select 1 from public.site_admins a
    where a.user_id = (select auth.uid())
  );
$$;

revoke all on function public.is_site_admin() from public;
grant execute on function public.is_site_admin() to anon, authenticated;

-- Visitors can read published videos only. Admins can read all videos.
drop policy if exists "Published videos are public" on public.videos;
create policy "Published videos are public" on public.videos
for select to anon, authenticated
using (is_published = true or public.is_site_admin());

-- Only the UUIDs explicitly added to site_admins can manage video rows.
drop policy if exists "Admins insert videos" on public.videos;
create policy "Admins insert videos" on public.videos
for insert to authenticated with check (public.is_site_admin());
drop policy if exists "Admins update videos" on public.videos;
create policy "Admins update videos" on public.videos
for update to authenticated using (public.is_site_admin()) with check (public.is_site_admin());
drop policy if exists "Admins delete videos" on public.videos;
create policy "Admins delete videos" on public.videos
for delete to authenticated using (public.is_site_admin());

-- No client-side access to the allowlist. Manage it only in SQL Editor.
revoke all on public.site_admins from anon, authenticated;
