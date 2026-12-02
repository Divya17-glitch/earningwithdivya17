-- Run in Supabase SQL editor. Then: Auth > disable "Allow new users to sign up", create ONE admin user,
-- and run:  insert into admins(user_id) values ('<that user id>');
create table admins(user_id uuid primary key references auth.users on delete cascade);
create or replace function is_admin() returns boolean language sql security definer stable set search_path=public
 as $$ select exists(select 1 from admins where user_id=auth.uid()) $$;
create table leads(id bigint generated always as identity primary key,created_at timestamptz default now(),
 ref text not null,contact text,category text,skill text,budget numeric,package_id text,source text,follow_up date,
 status text not null default 'New' check (status in ('New','Interested','Follow-up','Purchased','Not Interested')));
create table commission_rates(package_id text primary key,amount numeric not null);
insert into commission_rates values('bronze',870),('silver',1900),('gold',4000),('platinum',7350),('diamond',9500);
alter table admins enable row level security;
alter table leads enable row level security;
alter table commission_rates enable row level security;
create policy "admin leads" on leads for all using (is_admin()) with check (is_admin());
create policy "admin rates" on commission_rates for all using (is_admin()) with check (is_admin());
-- admins table has RLS and no policies: nobody can read/write it from the client.
