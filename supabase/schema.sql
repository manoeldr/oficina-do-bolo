create table if not exists public.people(id uuid primary key default gen_random_uuid(), name text not null, active boolean not null default true);
create table if not exists public.settings(id integer primary key check(id=1), minimum integer not null check(minimum between 1 and 10000));
insert into public.settings values(1,10) on conflict do nothing;
create table if not exists public.entries(id bigint generated always as identity primary key, user_id uuid not null references public.people(id), date date not null, description text not null, servings integer not null check(servings between 0 and 10000), status text not null check(status in ('approved','moment')), photo text);
create table if not exists public.pin_attempts(key text primary key, count integer not null, expires timestamptz not null);
create or replace function public.consume_attempt(k text) returns boolean language plpgsql set search_path=public as $$
declare n integer; begin
insert into pin_attempts values(k,1,now()+interval '5 minutes') on conflict(key) do update set count=case when pin_attempts.expires<=now() then 1 else pin_attempts.count+1 end, expires=case when pin_attempts.expires<=now() then now()+interval '5 minutes' else pin_attempts.expires end returning count into n; return n<=10; end; $$;
alter table public.people enable row level security;
alter table public.entries enable row level security;
alter table public.settings enable row level security;
alter table public.pin_attempts enable row level security;
revoke all on function public.consume_attempt(text) from public, anon, authenticated;
grant execute on function public.consume_attempt(text) to service_role;
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types) values('moments','moments',false,3000000,array['image/jpeg','image/png','image/webp']) on conflict(id) do nothing;
