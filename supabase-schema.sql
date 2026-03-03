-- ============================================================
-- Theatre Electrics PM — Supabase Schema
-- Run this in: Supabase Dashboard > SQL Editor > New Query
-- ============================================================

-- Shows table
create table if not exists shows (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  venue text,
  opening_night date,
  color text default '#3498db',
  created_at timestamptz default now()
);

-- Team members table
create table if not exists members (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  role text,
  color text default '#3498db',
  created_at timestamptz default now()
);

-- Categories (e.g. "Hang", "Practicals")
create table if not exists categories (
  id uuid primary key default gen_random_uuid(),
  show_id uuid references shows(id) on delete cascade,
  title text not null,
  sort_order integer default 0,
  created_at timestamptz default now()
);

-- Subcategories (e.g. "Grid", "Catwalk")
create table if not exists subcategories (
  id uuid primary key default gen_random_uuid(),
  category_id uuid references categories(id) on delete cascade,
  title text not null,
  sort_order integer default 0,
  created_at timestamptz default now()
);

-- Tasks
create table if not exists tasks (
  id uuid primary key default gen_random_uuid(),
  subcategory_id uuid references subcategories(id) on delete cascade,
  title text not null,
  notes text default '',
  done boolean default false,
  deadline date,
  sort_order integer default 0,
  created_at timestamptz default now()
);

-- Task <-> Member assignments (many-to-many)
create table if not exists task_assignees (
  task_id uuid references tasks(id) on delete cascade,
  member_id uuid references members(id) on delete cascade,
  primary key (task_id, member_id)
);

-- ============================================================
-- Row Level Security — allow all for now (no auth)
-- If you add auth later, update these policies
-- ============================================================
alter table shows enable row level security;
alter table members enable row level security;
alter table categories enable row level security;
alter table subcategories enable row level security;
alter table tasks enable row level security;
alter table task_assignees enable row level security;

create policy "Allow all shows" on shows for all using (true) with check (true);
create policy "Allow all members" on members for all using (true) with check (true);
create policy "Allow all categories" on categories for all using (true) with check (true);
create policy "Allow all subcategories" on subcategories for all using (true) with check (true);
create policy "Allow all tasks" on tasks for all using (true) with check (true);
create policy "Allow all task_assignees" on task_assignees for all using (true) with check (true);
