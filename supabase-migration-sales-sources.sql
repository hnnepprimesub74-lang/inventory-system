-- Run this once in the Supabase SQL editor for this project.
-- Adds "Sales Sources" (e.g. Website, Daraz) and a per-product record of which
-- sources a product has been listed on. A row in product_sales_sources means
-- "this product is listed on this source"; no row means "not listed".

create table if not exists sales_sources (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  created_at timestamptz not null default now()
);

create table if not exists product_sales_sources (
  product_id uuid not null references products(id) on delete cascade,
  source_id uuid not null references sales_sources(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (product_id, source_id)
);

alter table sales_sources enable row level security;
alter table product_sales_sources enable row level security;

create policy "Authenticated users can manage sales_sources"
  on sales_sources for all to authenticated using (true) with check (true);

create policy "Authenticated users can manage product_sales_sources"
  on product_sales_sources for all to authenticated using (true) with check (true);
