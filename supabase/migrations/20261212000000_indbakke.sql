-- Indbakke: tidligere notifikationer pr. person (12. dec 2026, kun HØBK).
-- Serveren lægger hver push-besked her (queuePush_), og beskeder til folk uden push (fx når en administrator sætter dem på en opgave).
-- Brugeren ser dem under Min side → Notifikationer og kan slette dem. Rækker ældre end 90 dage slettes automatisk (tick).
create table if not exists hoebk.indbakke (
  rid bigserial primary key,
  tidspunkt timestamptz,
  email text default '', titel text default '', tekst text default '', url text default '', tag text default ''
);
create index if not exists indbakke_email on hoebk.indbakke (email, rid desc);
create index if not exists indbakke_tidspunkt on hoebk.indbakke (tidspunkt);
alter table hoebk.indbakke enable row level security;
