-- AMOURA reviews schema. Run in Supabase SQL Editor.
create table if not exists public.reviews (
 id bigint generated always as identity primary key,
 customer_name text not null check (char_length(customer_name) between 1 and 60),
 product text not null check (product in ('Halawet el jibn','Knafeh/Knuafa','Basbosa med kokos','Flera bakverk')),
 rating smallint not null check (rating between 1 and 5),
 comment text not null check (char_length(comment) between 1 and 1200),
 is_public boolean not null default true,
 created_at timestamptz not null default now()
);
alter table public.reviews enable row level security;
drop policy if exists "Public can submit reviews" on public.reviews;
create policy "Public can submit reviews" on public.reviews for insert to anon, authenticated with check (is_public = true);
drop policy if exists "Public can read reviews" on public.reviews;
create policy "Public can read reviews" on public.reviews for select to anon, authenticated using (is_public = true);
grant insert, select on public.reviews to anon, authenticated;
grant usage, select on sequence public.reviews_id_seq to anon, authenticated;
