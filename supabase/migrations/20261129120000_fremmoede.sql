-- Fremmøde for holdets medlemmer (29. nov 2026, kun klubber med Conventus — i dag HØBK).
-- Trænere krydser af, hvilke børn fra holdet i Conventus der var til træning (erstatter papirlisterne).
-- Én række pr. barn pr. træning. Rækker ældre end 400 dage slettes automatisk.
create table if not exists hoebk.fremmoede (
  rid bigserial primary key,
  traening text default '', dag text default '', hold text default '', conventus_id text default '', navn text default '', af text default '',
  tidspunkt timestamptz
);
create unique index if not exists fremmoede_traening_medlem on hoebk.fremmoede (traening, conventus_id);
create index if not exists fremmoede_dag on hoebk.fremmoede (dag);
alter table hoebk.fremmoede enable row level security;
