-- Run after V1.0 schema.sql (also for existing installations).
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values ('portal-media','portal-media',true,20971520,array['image/webp','application/pdf']) on conflict(id) do update set public=true,file_size_limit=20971520,allowed_mime_types=excluded.allowed_mime_types;
drop policy if exists portal_media_read on storage.objects;
create policy portal_media_read on storage.objects for select to authenticated using(bucket_id='portal-media' and public.can_edit((storage.foldername(name))[1]));
drop policy if exists portal_media_insert on storage.objects;
create policy portal_media_insert on storage.objects for insert to authenticated with check(bucket_id='portal-media' and public.can_edit((storage.foldername(name))[1]));
drop policy if exists portal_media_delete on storage.objects;
create policy portal_media_delete on storage.objects for delete to authenticated using(bucket_id='portal-media' and public.can_edit((storage.foldername(name))[1]));
