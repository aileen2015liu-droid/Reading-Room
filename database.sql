-- Reading Room database schema (Supabase / Postgres)
-- Each signed-in user has their own shelf; row-level security
-- makes sure people can only see and change their own books.

create table public.shelf_books (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  book_id text not null,
  title text not null,
  author text default '',
  cover text default '',
  year text default '',
  book_rating numeric,
  status text not null check (status in ('want','out','finished')),
  due timestamptz,
  rating int default 0,
  created_at timestamptz default now(),
  unique (user_id, book_id)
);

alter table public.shelf_books enable row level security;

create policy "own shelf select" on public.shelf_books
  for select using (auth.uid() = user_id);
create policy "own shelf insert" on public.shelf_books
  for insert with check (auth.uid() = user_id);
create policy "own shelf update" on public.shelf_books
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own shelf delete" on public.shelf_books
  for delete using (auth.uid() = user_id);
