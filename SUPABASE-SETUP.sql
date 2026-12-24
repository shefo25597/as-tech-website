-- Review existing policies before running. This creates the public image bucket.
insert into storage.buckets(id,name,public) values('app-assets','app-assets',true)
on conflict(id) do update set public=excluded.public;

drop policy if exists "Public can read published apps" on public.apps;
create policy "Public can read published apps" on public.apps for select to anon,authenticated using(is_published=true);

drop policy if exists "Admins can manage apps" on public.apps;
create policy "Admins can manage apps" on public.apps for all to authenticated
using(exists(select 1 from public.site_admins sa where sa.user_id=auth.uid()))
with check(exists(select 1 from public.site_admins sa where sa.user_id=auth.uid()));

drop policy if exists "Admins manage app assets" on storage.objects;
create policy "Admins manage app assets" on storage.objects for all to authenticated
using(bucket_id='app-assets' and exists(select 1 from public.site_admins sa where sa.user_id=auth.uid()))
with check(bucket_id='app-assets' and exists(select 1 from public.site_admins sa where sa.user_id=auth.uid()));

drop policy if exists "Public can view app assets" on storage.objects;
create policy "Public can view app assets" on storage.objects for select to anon,authenticated using(bucket_id='app-assets');

-- Create your email/password user in Authentication first, then insert its UUID:
-- insert into public.site_admins(user_id) values('YOUR-AUTH-USER-UUID');
