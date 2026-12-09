-- SafeMe Supabase PostgreSQL Schema with Row Level Security (RLS)
create extension if not exists "pgcrypto";

-- 1. User Profiles (linked to auth.users)
create table if not exists public.user_profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  phone_number text not null,
  email text not null,
  sos_countdown_seconds int not null default 5,
  include_gps_in_sos boolean not null default true,
  restrict_location_to_primary boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2. Trusted Contacts
create table if not exists public.trusted_contacts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  phone_number text not null,
  relationship text not null,
  is_primary boolean not null default false,
  created_at timestamptz not null default now()
);

-- 3. Emergency Alerts
create table if not exists public.emergency_alerts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  latitude double precision,
  longitude double precision,
  status text not null check (status in ('demo_logged', 'pending', 'delivered', 'failed')),
  recipient_snapshot jsonb not null default '[]'::jsonb,
  triggered_at timestamptz not null default now()
);

-- 4. Safe Journeys
create table if not exists public.safe_journeys (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  start_location text not null,
  destination text not null,
  expected_arrival timestamptz not null,
  status text not null default 'active' check (status in ('active', 'completed', 'overdue', 'cancelled')),
  notified_contact_ids uuid[] not null default '{}',
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

-- 5. Safety Check-Ins
create table if not exists public.safety_check_ins (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  note text not null,
  due_at timestamptz not null,
  status text not null default 'scheduled' check (status in ('scheduled', 'safe', 'missed', 'cancelled')),
  created_at timestamptz not null default now()
);

-- 6. Notifications
create table if not exists public.notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  body text not null,
  category text not null,
  is_read boolean not null default false,
  created_at timestamptz not null default now()
);

-- 7. Location Sharing Sessions
create table if not exists public.location_sharing_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  latitude double precision not null,
  longitude double precision not null,
  shared_with_contact_ids uuid[] not null default '{}',
  expires_at timestamptz not null,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

-- Enable Row Level Security on all tables
alter table public.user_profiles enable row level security;
alter table public.trusted_contacts enable row level security;
alter table public.emergency_alerts enable row level security;
alter table public.safe_journeys enable row level security;
alter table public.safety_check_ins enable row level security;
alter table public.notifications enable row level security;
alter table public.location_sharing_sessions enable row level security;

-- Owner-only RLS policies (auth.uid() = user_id / id)
create policy "Users manage own profile" on public.user_profiles for all using (auth.uid() = id) with check (auth.uid() = id);
create policy "Users manage own contacts" on public.trusted_contacts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own alerts" on public.emergency_alerts for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own journeys" on public.safe_journeys for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own checkins" on public.safety_check_ins for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own notifications" on public.notifications for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own location sessions" on public.location_sharing_sessions for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
