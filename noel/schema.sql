-- Listes de vœux de Noël : schéma Supabase (à exécuter une fois dans SQL Editor)
-- Accès ouvert au rôle anon : toute personne ayant le lien du site peut lire et écrire ces trois tables.

create table if not exists public.noel_people (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 40),
  created_at timestamptz not null default now()
);

create table if not exists public.noel_lists (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 40),
  owner_id uuid not null references public.noel_people(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.noel_wishes (
  id uuid primary key default gen_random_uuid(),
  list_id uuid not null references public.noel_lists(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 120),
  note text not null default '' check (char_length(note) <= 500),
  price numeric(10,2) check (price is null or price >= 0),
  url text check (url is null or (url like 'https://%' and char_length(url) <= 600)),
  reserved_by uuid references public.noel_people(id) on delete set null,
  reserved_at timestamptz,
  created_at timestamptz not null default now()
);

alter table public.noel_people enable row level security;
alter table public.noel_lists  enable row level security;
alter table public.noel_wishes enable row level security;

create policy "noel_people_anon" on public.noel_people for all to anon using (true) with check (true);
create policy "noel_lists_anon"  on public.noel_lists  for all to anon using (true) with check (true);
create policy "noel_wishes_anon" on public.noel_wishes for all to anon using (true) with check (true);

grant select, insert, update, delete on public.noel_people, public.noel_lists, public.noel_wishes to anon;
