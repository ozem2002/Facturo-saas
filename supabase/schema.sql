create table if not exists public.documents (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  type text not null check (type in ('invoice','quote')),
  reference text not null,
  client_name text not null,
  document_date date not null,
  amount numeric(14,2) not null default 0 check (amount >= 0),
  currency text not null default 'XAF',
  description text not null default '',
  created_at timestamptz not null default now(),
  unique (user_id, reference)
);

alter table public.documents enable row level security;

drop policy if exists "Users can view own documents" on public.documents;
create policy "Users can view own documents"
on public.documents for select to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can create own documents" on public.documents;
create policy "Users can create own documents"
on public.documents for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own documents" on public.documents;
create policy "Users can update own documents"
on public.documents for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own documents" on public.documents;
create policy "Users can delete own documents"
on public.documents for delete to authenticated
using (auth.uid() = user_id);

grant select, insert, update, delete
on public.documents to authenticated;
