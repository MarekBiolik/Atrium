-- Per-member import/filter/merge rules (user_id + household membership)

create table public.bank_mappings (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  name text not null,
  mapping_json jsonb not null default '{}'::jsonb,
  sort_order integer not null default 0,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create table public.filter_rules (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  category_id uuid not null references public.categories (id) on delete cascade,
  conditions_json jsonb not null default '[]'::jsonb,
  combine_with text not null default 'or' check (combine_with in ('and', 'or')),
  sort_order integer not null default 0,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create table public.merge_rules (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  period text not null check (period in ('day', 'week', 'month', 'year')),
  conditions_json jsonb not null default '[]'::jsonb,
  counterparty_contains text not null default '',
  merged_description text not null,
  merged_counterparty text not null default '',
  sort_order integer not null default 0,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

create table public.view_filters (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  name text not null,
  filter_json jsonb not null default '{}'::jsonb,
  version integer not null default 1,
  created_at timestamptz not null default now()
);

alter table public.bank_mappings enable row level security;
alter table public.filter_rules enable row level security;
alter table public.merge_rules enable row level security;
alter table public.view_filters enable row level security;

-- Owner-only policies (member of household AND user_id = auth.uid())
create policy bank_mappings_all on public.bank_mappings
  for all to authenticated
  using (user_id = auth.uid() and public.is_household_member(household_id))
  with check (user_id = auth.uid() and public.is_household_member(household_id));

create policy filter_rules_all on public.filter_rules
  for all to authenticated
  using (user_id = auth.uid() and public.is_household_member(household_id))
  with check (user_id = auth.uid() and public.is_household_member(household_id));

create policy merge_rules_all on public.merge_rules
  for all to authenticated
  using (user_id = auth.uid() and public.is_household_member(household_id))
  with check (user_id = auth.uid() and public.is_household_member(household_id));

create policy view_filters_all on public.view_filters
  for all to authenticated
  using (user_id = auth.uid() and public.is_household_member(household_id))
  with check (user_id = auth.uid() and public.is_household_member(household_id));