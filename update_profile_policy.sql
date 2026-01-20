-- Allow Superadmins to update any profile (to assign agencies)
create policy "Superadmins can update any profile"
on profiles for update
using (
  exists (
    select 1 from profiles
    where profiles.id = auth.uid()
    and profiles.role = 'superadmin'
  )
);
