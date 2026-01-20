-- Create storage buckets
insert into storage.buckets (id, name, public)
values ('avatars', 'avatars', true)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('ads-banners', 'ads-banners', true)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('news-images', 'news-images', true)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('agency-logos', 'agency-logos', true)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('chat_images', 'chat_images', true)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('richmenu_images', 'richmenu_images', true)
on conflict (id) do nothing;

-- Set up RLS policies for avatars
drop policy if exists "Avatar images are publicly accessible" on storage.objects;
create policy "Avatar images are publicly accessible"
  on storage.objects for select
  using ( bucket_id = 'avatars' );

drop policy if exists "Anyone can upload an avatar" on storage.objects;
create policy "Anyone can upload an avatar"
  on storage.objects for insert
  with check ( bucket_id = 'avatars' );

drop policy if exists "Anyone can update an avatar" on storage.objects;
create policy "Anyone can update an avatar"
  on storage.objects for update
  with check ( bucket_id = 'avatars' );

-- Set up RLS policies for ads-banners
drop policy if exists "Ads banners are publicly accessible" on storage.objects;
create policy "Ads banners are publicly accessible"
  on storage.objects for select
  using ( bucket_id = 'ads-banners' );

drop policy if exists "Anyone can upload ads banners" on storage.objects;
create policy "Anyone can upload ads banners"
  on storage.objects for insert
  with check ( bucket_id = 'ads-banners' );

-- Set up RLS policies for news-images
drop policy if exists "News images are publicly accessible" on storage.objects;
create policy "News images are publicly accessible"
  on storage.objects for select
  using ( bucket_id = 'news-images' );

drop policy if exists "Anyone can upload news images" on storage.objects;
create policy "Anyone can upload news images"
  on storage.objects for insert
  with check ( bucket_id = 'news-images' );

-- Set up RLS policies for agency-logos
drop policy if exists "Agency logos are publicly accessible" on storage.objects;
create policy "Agency logos are publicly accessible"
  on storage.objects for select
  using ( bucket_id = 'agency-logos' );

drop policy if exists "Anyone can upload agency logos" on storage.objects;
create policy "Anyone can upload agency logos"
  on storage.objects for insert
  with check ( bucket_id = 'agency-logos' );

-- Set up RLS policies for chat_images
drop policy if exists "Chat images are publicly accessible" on storage.objects;
create policy "Chat images are publicly accessible"
  on storage.objects for select
  using ( bucket_id = 'chat_images' );

drop policy if exists "Anyone can upload chat images" on storage.objects;
create policy "Anyone can upload chat images"
  on storage.objects for insert
  with check ( bucket_id = 'chat_images' );

-- Set up RLS policies for richmenu_images
drop policy if exists "Richmenu images are publicly accessible" on storage.objects;
create policy "Richmenu images are publicly accessible"
  on storage.objects for select
  using ( bucket_id = 'richmenu_images' );

drop policy if exists "Anyone can upload richmenu images" on storage.objects;
create policy "Anyone can upload richmenu images"
  on storage.objects for insert
  with check ( bucket_id = 'richmenu_images' );
