-- Run in Supabase SQL Editor for project afghandot.
-- Table was created previously; this adjusts RLS policies for the shared workflow.

alter table public.doctor_registrations enable row level security;

-- Remove policies from the earlier setup so this script can be rerun.
drop policy if exists "Allow public registration" on public.doctor_registrations;
drop policy if exists "Allow public reading approved doctors" on public.doctor_registrations;
drop policy if exists "Admin can read registrations" on public.doctor_registrations;
drop policy if exists "Admin can update registrations" on public.doctor_registrations;

-- Visitors may submit new Pending registrations only.
create policy "Allow public registration"
on public.doctor_registrations for insert to anon
with check (status = 'Pending');

-- Public visitors can read approved doctor profiles only.
create policy "Allow public reading approved doctors"
on public.doctor_registrations for select to anon
using (status = 'Approved');

-- The named admin account can read Pending registrations and update statuses.
create policy "Admin can read registrations"
on public.doctor_registrations for select to authenticated
using ((auth.jwt() ->> 'email') = 'wardakmeena5@gmail.com');

create policy "Admin can update registrations"
on public.doctor_registrations for update to authenticated
using ((auth.jwt() ->> 'email') = 'wardakmeena5@gmail.com')
with check ((auth.jwt() ->> 'email') = 'wardakmeena5@gmail.com');
