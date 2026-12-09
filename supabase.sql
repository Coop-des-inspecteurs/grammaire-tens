-- À coller dans Supabase > SQL Editor > Run.
-- 1) Tables fermées (RLS actif, aucune politique): personne ne peut les lire directement avec la clé publique.
create table if not exists progress (
  device_id uuid primary key,
  updated_at timestamptz not null default now(),
  payload jsonb not null
);
alter table progress enable row level security;

create table if not exists parent_secret (secret text not null);
alter table parent_secret enable row level security;

-- 2) Le téléphone n’a le droit que d’enregistrer son résumé.
create or replace function save_progress(dev uuid, data jsonb) returns void
language sql security definer set search_path = public as $$
  insert into progress(device_id, payload, updated_at) values (dev, data, now())
  on conflict (device_id) do update set payload = excluded.payload, updated_at = now();
$$;

-- 3) Seul celui qui connaît le secret peut lire.
create or replace function get_progress(s text) returns table(device_id uuid, updated_at timestamptz, payload jsonb)
language sql security definer set search_path = public as $$
  select p.device_id, p.updated_at, p.payload from progress p
  where exists (select 1 from parent_secret ps where ps.secret = s)
  order by p.updated_at desc;
$$;

revoke all on function save_progress(uuid, jsonb) from public;
revoke all on function get_progress(text) from public;
grant execute on function save_progress(uuid, jsonb) to anon;
grant execute on function get_progress(text) to anon;

-- 4) CHOISIS TON SECRET (long, au hasard) en remplaçant le texte ci-dessous avant de lancer:
insert into parent_secret(secret) values ('REMPLACE-PAR-UN-LONG-SECRET-AU-HASARD');
