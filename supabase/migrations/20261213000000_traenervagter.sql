-- Trænerplan (13. dec 2026): hvem der træner hvilken træning.
-- noegle 'f:<ugedag>:<gruppe>[:<hold>]' = faste trænere (gentages hver uge, ugedag 1=mandag … 7=søndag).
-- noegle 't:<dato>:<gruppe>[:<hold>]' (samme id som træningen i appen) = trænerne netop den dag (vikar, ferie, sygdom) —
-- går forud for de faste. emails = semikolonsepareret. Dagsrækker ældre end 400 dage slettes automatisk.
-- Findes i både NKB (public) og HØBK (hoebk), fordi serverkoden er fælles.
create table if not exists public.traenervagter (
  rid bigserial primary key,
  noegle text default '', emails text default '', note text default '', af text default '', tidspunkt timestamptz
);
create unique index if not exists traenervagter_noegle on public.traenervagter (noegle);
alter table public.traenervagter enable row level security;

create table if not exists hoebk.traenervagter (
  rid bigserial primary key,
  noegle text default '', emails text default '', note text default '', af text default '', tidspunkt timestamptz
);
create unique index if not exists traenervagter_noegle on hoebk.traenervagter (noegle);
alter table hoebk.traenervagter enable row level security;
