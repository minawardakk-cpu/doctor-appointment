-- Run in Supabase SQL Editor for the Doctor's Appointment project.
-- Enables public pending submissions, public reading of approved profiles, and admin review.

alter table public.doctor_registrations enable row level security;

drop policy if exists "Allow public registration" on public.doctor_registrations;
drop policy if exists "Allow public reading approved doctors" on public.doctor_registrations;
drop policy if exists "Admin can read registrations" on public.doctor_registrations;
drop policy if exists "Admin can update registrations" on public.doctor_registrations;

create policy "Allow public registration"
on public.doctor_registrations for insert to anon, authenticated
with check (status = 'Pending');

create policy "Allow public reading approved doctors"
on public.doctor_registrations for select to anon, authenticated
using (status = 'Approved');

create policy "Admin can read registrations"
on public.doctor_registrations for select to authenticated
using ((auth.jwt() ->> 'email') = 'wardakmeena5@gmail.com');

create policy "Admin can update registrations"
on public.doctor_registrations for update to authenticated
using ((auth.jwt() ->> 'email') = 'wardakmeena5@gmail.com')
with check ((auth.jwt() ->> 'email') = 'wardakmeena5@gmail.com');
