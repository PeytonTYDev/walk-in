-- Listing fields for each art piece: product name, concept, artist, format
-- (physical or digital), exact dimensions, the date it was made and an
-- optional auction. Safe to run more than once. Demo data is invented.

alter table public.pieces
  add column if not exists product_name text,
  add column if not exists concept text,
  add column if not exists artist_name text,
  add column if not exists format text not null default 'physical',
  add column if not exists width_cm numeric,
  add column if not exists height_cm numeric,
  add column if not exists depth_cm numeric,
  add column if not exists digital_file text,
  add column if not exists created_on date,
  add column if not exists auction_at timestamptz,
  add column if not exists auction_url text,
  add column if not exists listed_at timestamptz not null default now();

-- A digital piece has no paper or paper size.
alter table public.pieces alter column paper drop not null;
alter table public.pieces alter column size_cm drop not null;

alter table public.pieces drop constraint if exists pieces_format_check;
alter table public.pieces add constraint pieces_format_check
  check (format in ('physical', 'digital'));

-- A physical piece must say how big it is.
alter table public.pieces drop constraint if exists pieces_physical_size_check;
alter table public.pieces add constraint pieces_physical_size_check
  check (format = 'digital' or (width_cm is not null and height_cm is not null)) not valid;

comment on column public.pieces.product_name is 'The name of the listing as sold, for example "Low Tide No. 1, risograph print, 30 x 40 cm".';
comment on column public.pieces.title is 'The title of the artwork itself.';
comment on column public.pieces.short_description is 'What the piece looks like, in one or two sentences.';
comment on column public.pieces.concept is 'The idea behind the piece: what it is about.';
comment on column public.pieces.story is 'How the piece came to be made.';
comment on column public.pieces.format is 'physical or digital.';
comment on column public.pieces.digital_file is 'For a digital piece: file type and pixel size.';
comment on column public.pieces.remaining is 'Stock: how many are still available.';
comment on column public.pieces.purchase_url is 'Where to buy.';
comment on column public.pieces.created_on is 'The date the artist finished the piece.';
comment on column public.pieces.auction_at is 'When the auction opens, if this piece has one.';
comment on column public.pieces.listed_at is 'When the listing was added to the database.';

-- ---------- Demo data for the new fields ----------

update public.pieces set
  artist_name = 'Ines Halden',
  format = 'physical',
  width_cm = split_part(size_cm, ' x ', 1)::numeric,
  height_cm = split_part(size_cm, ' x ', 2)::numeric,
  product_name = title || ', ' || lower(split_part(technique, ',', 1)) || ', ' || size_cm || ' cm'
where artist_name is null;

update public.pieces p set concept = d.concept, created_on = d.created_on::date
from (values
  ('low-tide-no-1', 'The sea never returns to the same line. A print about accepting that nothing repeats exactly, not even a print.', '2026-03-14'),
  ('low-tide-no-2', 'The same place at the other end of the day. Made as a pair, to show how much a view depends on the hour.', '2026-03-21'),
  ('harbour-wall', 'Memory makes things bigger and brighter than they were. The wall is drawn as remembered, not as measured.', '2025-09-06'),
  ('first-bus', 'One small light in a sleeping town. About the people who are already awake while everyone else is not.', '2026-01-18'),
  ('bakery-light', 'Work that happens while others sleep. The light is the subject; the baker is never shown.', '2026-02-08'),
  ('night-laundry', 'Ordinary things look strange at night. Washing on a line becomes a row of sails.', '2025-11-02'),
  ('rain-chart-april', 'A month of weather turned into a picture. Data kept by hand, with its mistakes left in.', '2026-05-03'),
  ('wind-study', 'Drawing as a record of the body. The lines lean because the artist was leaning.', '2026-06-20')
) as d(slug, concept, created_on)
where p.slug = d.slug and p.concept is null;

-- One piece with an auction, to show the field: the artist's proof of Harbour Wall.
update public.pieces set
  auction_at = '2027-01-15 12:00:00+00',
  auction_url = 'https://haldenprints.example/auction/harbour-wall-artist-proof'
where slug = 'harbour-wall' and auction_at is null;

alter table public.pieces validate constraint pieces_physical_size_check;
