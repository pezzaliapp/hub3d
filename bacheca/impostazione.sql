-- Bacheca di PezzaliHub 3D: da incollare UNA volta in Supabase › SQL Editor › Run.
-- Cambia SOLO l'email nella riga indicata. Tutto resta nel piano gratuito.

-- 1. Chi è l'autore (l'unico che può inviare e togliere documenti)
create or replace function public.e_autore() returns boolean
language sql stable as $$
  select coalesce(auth.jwt()->>'email','') = 'LA-TUA-EMAIL@esempio.it'   -- <== metti qui la tua email
$$;

-- 2. Elenco dei documenti: tutti leggono, solo l'autore scrive
create table if not exists public.bacheca(
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  titolo text not null check (char_length(titolo) between 1 and 90),
  nota text check (char_length(nota) <= 400),
  path text not null unique,
  size bigint
);
alter table public.bacheca enable row level security;
drop policy if exists "bacheca leggono tutti" on public.bacheca;
drop policy if exists "bacheca scrive autore" on public.bacheca;
drop policy if exists "bacheca toglie autore" on public.bacheca;
create policy "bacheca leggono tutti" on public.bacheca for select to anon, authenticated using (true);
create policy "bacheca scrive autore" on public.bacheca for insert to authenticated with check (public.e_autore());
create policy "bacheca toglie autore" on public.bacheca for delete to authenticated using (public.e_autore());

-- 3. Avviso in diretta a chi è in piazza
do $$ begin
  alter publication supabase_realtime add table public.bacheca;
exception when duplicate_object then null; end $$;

-- 4. Spazio per i file: pubblico in lettura, massimo 50 MB a file
insert into storage.buckets (id, name, public, file_size_limit)
values ('bacheca', 'bacheca', true, 52428800)
on conflict (id) do update set public = true, file_size_limit = 52428800;
drop policy if exists "bacheca file autore carica" on storage.objects;
drop policy if exists "bacheca file autore vede" on storage.objects;
drop policy if exists "bacheca file autore toglie" on storage.objects;
create policy "bacheca file autore carica" on storage.objects for insert to authenticated with check (bucket_id = 'bacheca' and public.e_autore());
create policy "bacheca file autore vede" on storage.objects for select to authenticated using (bucket_id = 'bacheca' and public.e_autore());
create policy "bacheca file autore toglie" on storage.objects for delete to authenticated using (bucket_id = 'bacheca' and public.e_autore());
