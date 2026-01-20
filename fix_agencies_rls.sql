-- Enable RLS on agencies table
alter table agencies enable row level security;

-- Policy 1: Everyone can view agencies (Public Read)
create policy "Agencies are viewable by everyone"
on agencies for select
using ( true );

-- Policy 2: Only Superadmins can insert/update/delete agencies
create policy "Superadmins can manage agencies"
on agencies for all
using (
  exists (
    select 1 from profiles
    where profiles.id = auth.uid()
    and profiles.role = 'superadmin'
  )
);
