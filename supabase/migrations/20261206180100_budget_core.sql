-- Shared household budget tables (ADR 0002)
-- Generic Polish category seed; persons start empty (no personal names).

create table public.categories (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  name text not null,
  parent_id uuid references public.categories (id) on delete cascade,
  icon_id text not null default 'category',
  icon_color integer not null default -10461087,
  color integer not null default -657931,
  type text not null check (type in ('expense', 'income')),
  sort_order integer not null default 0,
  is_ignore boolean not null default false,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create index categories_household_idx on public.categories (household_id);

create table public.persons (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  name text not null,
  sort_order integer not null default 0,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create index persons_household_idx on public.persons (household_id);

create table public.transactions (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  description text not null,
  amount double precision not null,
  currency text not null default 'PLN',
  booking_date date not null,
  source_file text,
  row_index integer,
  importer_user_id uuid not null references auth.users (id),
  person_id uuid references public.persons (id) on delete set null,
  resolved_category_id uuid references public.categories (id) on delete set null,
  original_description text,
  original_amount double precision,
  counterparty text,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create index transactions_household_date_idx on public.transactions (household_id, booking_date desc);

alter table public.categories enable row level security;
alter table public.persons enable row level security;
alter table public.transactions enable row level security;

create policy categories_select on public.categories
  for select to authenticated using (public.is_household_member(household_id));
create policy categories_insert on public.categories
  for insert to authenticated with check (public.is_household_member(household_id));
create policy categories_update on public.categories
  for update to authenticated
  using (public.is_household_member(household_id))
  with check (public.is_household_member(household_id));
create policy categories_delete on public.categories
  for delete to authenticated using (public.is_household_member(household_id));

create policy persons_select on public.persons
  for select to authenticated using (public.is_household_member(household_id));
create policy persons_insert on public.persons
  for insert to authenticated with check (public.is_household_member(household_id));
create policy persons_update on public.persons
  for update to authenticated
  using (public.is_household_member(household_id))
  with check (public.is_household_member(household_id));
create policy persons_delete on public.persons
  for delete to authenticated using (public.is_household_member(household_id));

create policy transactions_select on public.transactions
  for select to authenticated using (public.is_household_member(household_id));
create policy transactions_insert on public.transactions
  for insert to authenticated
  with check (public.is_household_member(household_id) and importer_user_id = auth.uid());
create policy transactions_update on public.transactions
  for update to authenticated
  using (public.is_household_member(household_id))
  with check (public.is_household_member(household_id));
create policy transactions_delete on public.transactions
  for delete to authenticated using (public.is_household_member(household_id));

create or replace function public.seed_default_categories(hid uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  p uuid;
begin
  insert into public.categories (household_id, name, type, sort_order, is_ignore, icon_color, color)
  values (hid, 'Ignoruj', 'expense', -1, true, -10461087, -1513240);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Jedzenie', 'expense', 0, -15354302, -1245197);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Ubrania', 'expense', 1, -8504339, -657409);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Zdrowie', 'expense', 2, -2032312, -57582) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Apteka', p, 'expense', 0, -2032312, -57582),
    (hid, 'Lekarz', p, 'expense', 1, -2032312, -57582);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Usługi', 'expense', 3, -2412937, -183048);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Transport', 'expense', 4, -2522874, -20869) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Paliwo', p, 'expense', 0, -2522874, -20869),
    (hid, 'Bilety', p, 'expense', 1, -2522874, -20869),
    (hid, 'Auto', p, 'expense', 2, -2522874, -20869);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Dom', 'expense', 5, -14352341, -1051905) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Rachunki', p, 'expense', 0, -14352341, -1051905),
    (hid, 'Zakupy', p, 'expense', 1, -14352341, -1051905);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Zajęcia dodatkowe', 'expense', 6, -16237006, -196865);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Rozrywka', 'expense', 7, -7132182, -657409) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Wyjazdy', p, 'expense', 0, -7132182, -657409),
    (hid, 'Wyjścia', p, 'expense', 1, -7132182, -657409),
    (hid, 'Zachcianki', p, 'expense', 2, -7132182, -657409);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Prezenty', 'expense', 8, -4181293, -176897) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Urodziny', p, 'expense', 0, -4181293, -176897),
    (hid, 'Imprezy', p, 'expense', 1, -4181293, -176897);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Pozostałe', 'expense', 9, -10197916, -921959);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Zobowiązania', 'expense', 10, -12105913, -461056) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Kredyt', p, 'expense', 0, -12105913, -461056),
    (hid, 'Budowa', p, 'expense', 1, -12105913, -461056),
    (hid, 'Remont', p, 'expense', 2, -12105913, -461056),
    (hid, 'Leasing', p, 'expense', 3, -12105913, -461056);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Inwestycje', 'expense', 11, -16027416, -986118) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Inwestycja', p, 'expense', 0, -16027416, -986118),
    (hid, 'Nadpłata', p, 'expense', 1, -16027416, -986118);

  insert into public.categories (household_id, name, type, sort_order, icon_color, color)
  values (hid, 'Przychód', 'income', 0, -16450459, -1244715) returning id into p;
  insert into public.categories (household_id, name, parent_id, type, sort_order, icon_color, color) values
    (hid, 'Praca', p, 'income', 0, -16450459, -1244715),
    (hid, 'Dodatkowe', p, 'income', 1, -16450459, -1244715),
    (hid, 'Koszty przychodu', p, 'income', 2, -16450459, -1244715);
end;
$$;

revoke all on function public.seed_default_categories(uuid) from public;
grant execute on function public.seed_default_categories(uuid) to authenticated;

-- Seed categories when a household is created
create or replace function public.create_household()
returns public.households
language plpgsql
security definer
set search_path = public
as $$
declare
  h public.households;
  code text;
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;
  if exists (select 1 from public.household_members where user_id = auth.uid()) then
    raise exception 'already in a household';
  end if;

  loop
    code := upper(substr(encode(extensions.gen_random_bytes(6), 'hex'), 1, 8));
    exit when not exists (select 1 from public.households where invite_code = code);
  end loop;

  insert into public.households (invite_code, created_by)
  values (code, auth.uid())
  returning * into h;

  insert into public.household_members (household_id, user_id, role)
  values (h.id, auth.uid(), 'owner');

  perform public.seed_default_categories(h.id);

  return h;
end;
$$;

-- Isolation helper for tests: stranger cannot see another household transactions