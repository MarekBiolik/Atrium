-- Exchange rates + analysis view with security_invoker

create table public.exchange_rates (
  id uuid primary key default gen_random_uuid(),
  household_id uuid not null references public.households (id) on delete cascade,
  currency text not null,
  rate double precision not null,
  period_type text not null check (period_type in ('month', 'day')),
  period_key text not null,
  version integer not null default 1,
  created_at timestamptz not null default now(),
  unique (household_id, currency, period_type, period_key)
);

create index exchange_rates_household_idx on public.exchange_rates (household_id);

alter table public.exchange_rates enable row level security;

create policy exchange_rates_select on public.exchange_rates
  for select to authenticated using (public.is_household_member(household_id));
create policy exchange_rates_insert on public.exchange_rates
  for insert to authenticated with check (public.is_household_member(household_id));
create policy exchange_rates_update on public.exchange_rates
  for update to authenticated
  using (public.is_household_member(household_id))
  with check (public.is_household_member(household_id));
create policy exchange_rates_delete on public.exchange_rates
  for delete to authenticated using (public.is_household_member(household_id));

create or replace view public.transaction_monthly_totals
with (security_invoker = true)
as
select
  t.household_id,
  to_char(t.booking_date, 'YYYY-MM') as month_key,
  coalesce(c.name, 'Uncategorized') as category_name,
  c.type as category_type,
  sum(t.amount) as total_amount,
  t.currency
from public.transactions t
left join public.categories c on c.id = t.resolved_category_id
group by t.household_id, month_key, category_name, c.type, t.currency;