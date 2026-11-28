-- Prøvespillere (29. nov 2026, kun klubber med Conventus — i dag HØBK).
-- Børn til prøvetræning: trænere registrerer navn + forælderens e-mail og krydser af ved hver træning. Efter anden prøvetræning sendes
-- én mail med link til indmeldelse i Conventus (først når en administrator har godkendt teksten med en prøvemail).
-- Rækkerne slettes automatisk 14 dage efter, at barnet står i Conventus, eller 90 dage efter sidste prøvetræning.
create table if not exists hoebk.proevespillere (
  rid bigserial primary key,
  id text default '', oprettet timestamptz, navn text default '', email text default '', hold text default '', traeninger text default '',
  sidst timestamptz, mail text default '', mail_tid timestamptz, fejl text default '', af text default '', medlem timestamptz
);
alter table hoebk.proevespillere enable row level security;
