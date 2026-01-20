-- Add missing columns to agencies table
alter table agencies
add column if not exists website_url text,
add column if not exists contact_email text,
add column if not exists contact_phone text,
add column if not exists logo_url text;
