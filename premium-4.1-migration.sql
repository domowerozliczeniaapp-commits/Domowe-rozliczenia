-- Domowe Rozliczenia Premium 4.1
-- Uruchom jeden raz w Supabase SQL Editor przed wdrożeniem plików 4.1.
-- Nie usuwa danych, rachunków, mieszkańców ani istniejących tokenów mieszkańców.

create table if not exists public.shared_view_links (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  token text not null unique,
  created_at timestamptz not null default now(),
  constraint shared_view_token_length check (length(token) between 40 and 200)
);

alter table public.shared_view_links enable row level security;
revoke all on table public.shared_view_links from anon, public;
grant select, insert, delete on table public.shared_view_links to authenticated;
grant usage, select on sequence public.shared_view_links_id_seq to authenticated;

drop policy if exists "Admin reads own shared links" on public.shared_view_links;
drop policy if exists "Admin creates own shared links" on public.shared_view_links;
drop policy if exists "Admin deletes own shared links" on public.shared_view_links;
create policy "Admin reads own shared links" on public.shared_view_links
  for select to authenticated using (auth.uid() = user_id);
create policy "Admin creates own shared links" on public.shared_view_links
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Admin deletes own shared links" on public.shared_view_links
  for delete to authenticated using (auth.uid() = user_id);

-- Token daje wyłącznie odczyt publicznego, ograniczonego zestawienia.
-- Nie zwraca app_state, liczników, szablonów, ustawień ani danych logowania.
create or replace function public.get_shared_house_summary(p_token text)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_user_id uuid;
  v_data jsonb;
begin
  if p_token is null or length(p_token) < 40 or length(p_token) > 200 then
    return null;
  end if;

  select user_id into v_user_id
  from public.shared_view_links
  where token = p_token;

  if v_user_id is null then
    return null;
  end if;

  -- public_summary jest publikowany przez aplikację jako ograniczony model rachunków.
  select data into v_data from public.public_summary where id = 1;
  if v_data is null then
    return jsonb_build_object('people', '[]'::jsonb, 'months', '[]'::jsonb, 'bills', '[]'::jsonb, 'payments', '[]'::jsonb);
  end if;

  return jsonb_build_object(
    'people', coalesce(v_data->'people', '[]'::jsonb),
    'months', coalesce(v_data->'months', '[]'::jsonb),
    'bills', coalesce(v_data->'bills', '[]'::jsonb),
    'payments', coalesce(v_data->'payments', '[]'::jsonb),
    'updated_at', v_data->>'updated_at'
  );
end;
$$;

revoke all on function public.get_shared_house_summary(text) from public;
grant execute on function public.get_shared_house_summary(text) to anon, authenticated;
