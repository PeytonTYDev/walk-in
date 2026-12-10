-- Ask the Studio: tables, read-only access, and demo data.
-- Everything here is invented demo data. Safe to run more than once.

create table if not exists public.studio (
  id int primary key default 1 check (id = 1),
  name text not null,
  artist text not null,
  location text not null,
  about text not null,
  shipping text not null,
  returns text not null,
  contact text not null
);

create table if not exists public.pieces (
  id bigint generated always as identity primary key,
  slug text unique not null,
  title text not null,
  series text not null,
  year int not null,
  technique text not null,
  colours text not null,
  paper text not null,
  size_cm text not null,
  edition_size int not null,
  remaining int not null check (remaining >= 0),
  price_usd int not null,
  short_description text not null,
  story text not null,
  image_path text not null,
  purchase_url text not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.faqs (
  id bigint generated always as identity primary key,
  piece_slug text references public.pieces (slug) on delete cascade,
  question text not null,
  answer text not null
);

-- Keep updated_at honest whenever the owner changes a piece.
create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end $$;

drop trigger if exists pieces_touch on public.pieces;
create trigger pieces_touch before update on public.pieces
for each row execute function public.touch_updated_at();

-- Read-only for the public. No insert, update or delete policy exists,
-- so visitors and the AI connection can only read.
alter table public.studio enable row level security;
alter table public.pieces enable row level security;
alter table public.faqs enable row level security;

drop policy if exists "public read studio" on public.studio;
drop policy if exists "public read pieces" on public.pieces;
drop policy if exists "public read faqs" on public.faqs;
create policy "public read studio" on public.studio for select to anon, authenticated using (true);
create policy "public read pieces" on public.pieces for select to anon, authenticated using (true);
create policy "public read faqs" on public.faqs for select to anon, authenticated using (true);

grant usage on schema public to anon, authenticated;
grant select on public.studio, public.pieces, public.faqs to anon, authenticated;

-- Live updates on the gallery page when the owner changes a piece.
do $$
begin
  alter publication supabase_realtime add table public.pieces;
exception when duplicate_object then null;
end $$;

-- ---------- Demo data ----------

insert into public.studio (id, name, artist, location, about, shipping, returns, contact)
values (
  1,
  'Halden Print Studio',
  'Ines Halden',
  'A one-room studio above a bicycle repair shop',
  'Ines Halden makes small editions of risograph and screen prints about coastlines, weather and the hours when a town is half asleep. Every print is pulled, signed and numbered by hand. When an edition is gone it is not reprinted.',
  'Prints ship flat between boards within 3 working days. Worldwide shipping is a flat 12 USD, free for orders of two or more prints.',
  'Returns are accepted within 14 days if the print arrives damaged or is not what you expected. The studio pays return postage for damaged prints.',
  'hello@haldenprints.example'
)
on conflict (id) do update set
  name = excluded.name, artist = excluded.artist, location = excluded.location,
  about = excluded.about, shipping = excluded.shipping, returns = excluded.returns,
  contact = excluded.contact;

insert into public.pieces
  (slug, title, series, year, technique, colours, paper, size_cm, edition_size, remaining, price_usd, short_description, story, image_path, purchase_url)
values
  ('low-tide-no-1', 'Low Tide No. 1', 'Shoreline', 2026, 'Risograph, 3 layers', 'Teal, sand, coral', 'Munken Pure 170gsm', '30 x 40', 40, 12, 85,
   'Bands of teal water pulling back from a sand flat, with one coral sun.',
   'Made after a week of walking the same beach at six in the morning. Ines photographed the waterline every day and noticed it never came back to the same place twice. The three layers are printed slightly out of register on purpose, so every print in the edition sits a little differently.',
   'low-tide-no-1.svg', 'https://haldenprints.example/shop/low-tide-no-1'),
  ('low-tide-no-2', 'Low Tide No. 2', 'Shoreline', 2026, 'Risograph, 3 layers', 'Navy, sand, mint', 'Munken Pure 170gsm', '30 x 40', 40, 3, 85,
   'The evening partner to No. 1: navy water, a mint horizon and a low pale moon.',
   'The same beach twelve hours later. Ines printed this one on the day a storm cut the power, so the first ten were dried by candlelight on a clothes line. It is the fastest-selling print the studio has made.',
   'low-tide-no-2.svg', 'https://haldenprints.example/shop/low-tide-no-2'),
  ('harbour-wall', 'Harbour Wall', 'Shoreline', 2025, 'Screen print, 2 layers', 'Slate blue, rust', 'Somerset Satin 300gsm', '50 x 70', 25, 7, 160,
   'A long rust wall cutting across slate water. The largest print in the studio.',
   'The harbour wall in the town where Ines grew up was painted rust red every spring by whoever lost a bet at the fishing club. This print is the wall as she remembers it, which is longer and redder than it really was.',
   'harbour-wall.svg', 'https://haldenprints.example/shop/harbour-wall'),
  ('first-bus', 'First Bus', 'Half Asleep', 2026, 'Risograph, 2 layers', 'Yellow, charcoal', 'Munken Pure 170gsm', '21 x 30', 60, 31, 45,
   'A single lit bus window in a dark street. Small, warm and the most affordable print here.',
   'The 5:40 bus passes the studio with one passenger most mornings. Ines never learned who it was. The yellow is a fluorescent ink that glows a little under evening lamps.',
   'first-bus.svg', 'https://haldenprints.example/shop/first-bus'),
  ('bakery-light', 'Bakery Light', 'Half Asleep', 2026, 'Risograph, 3 layers', 'Orange, pink, charcoal', 'Munken Pure 170gsm', '21 x 30', 60, 18, 45,
   'Warm orange light falling out of a doorway onto a pink pavement.',
   'The bakery across the road starts at three in the morning. For a month the only light on the street was their door. Ines drew this standing in her own doorway with a coffee, and gave the first print of the edition to the baker.',
   'bakery-light.svg', 'https://haldenprints.example/shop/bakery-light'),
  ('night-laundry', 'Night Laundry', 'Half Asleep', 2025, 'Screen print, 3 layers', 'Violet, cream, red', 'Somerset Satin 300gsm', '40 x 50', 30, 0, 120,
   'Cream sheets on a line against a violet sky. This edition is sold out.',
   'Someone on the next roof hangs washing at midnight. The sheets catch the street light and look like sails. All 30 prints of this edition have sold; the studio keeps a waiting list in case one is returned.',
   'night-laundry.svg', 'https://haldenprints.example/shop/night-laundry'),
  ('rain-chart-april', 'Rain Chart, April', 'Weather Diary', 2026, 'Risograph, 2 layers', 'Blue, grey', 'Munken Pure 170gsm', '30 x 40', 50, 22, 70,
   'Thirty columns of blue marks, one for each day of April, taller when it rained more.',
   'Ines kept a jar on the studio windowsill and measured the rain every evening in April. Each column is one day. The tallest is the 14th, when the jar overflowed and she guessed.',
   'rain-chart-april.svg', 'https://haldenprints.example/shop/rain-chart-april'),
  ('wind-study', 'Wind Study', 'Weather Diary', 2026, 'Screen print, 2 layers', 'Green, cream', 'Somerset Satin 300gsm', '40 x 50', 30, 9, 110,
   'Rows of green strokes leaning harder and harder to the right.',
   'Drawn from the grass on the headland during a gale warning. Each row was drawn in one breath. The last rows are almost flat because by then Ines could barely stand up.',
   'wind-study.svg', 'https://haldenprints.example/shop/wind-study')
on conflict (slug) do nothing;

delete from public.faqs;
insert into public.faqs (piece_slug, question, answer) values
  (null, 'Are the prints signed?', 'Yes. Every print is signed and numbered in pencil on the front, bottom right.'),
  (null, 'Do prints come framed?', 'No. Prints are sold unframed so they ship flat and safely. Each listing gives the exact size so a standard frame fits.'),
  (null, 'Will a sold-out edition be reprinted?', 'No. When an edition is gone it is gone. You can join the waiting list by email in case a print is returned.'),
  (null, 'Can I visit the studio?', 'By arrangement on Saturdays. Email the studio first, because the stairs are steep and the studio holds four people at most.'),
  ('low-tide-no-1', 'Why does my print look slightly different from the photo?', 'The three layers are printed slightly out of register on purpose, so each print in the edition is a little different.'),
  ('low-tide-no-2', 'Is this a pair with Low Tide No. 1?', 'Yes. They are the same size and paper and were made to hang side by side, No. 1 on the left.'),
  ('harbour-wall', 'What frame fits Harbour Wall?', 'It is 50 x 70 cm, a standard frame size. A white mount is not needed; the print has its own 3 cm border.'),
  ('first-bus', 'Does the yellow really glow?', 'It is a fluorescent ink, so it looks brighter than normal ink, most of all under warm lamps. It does not glow in the dark.'),
  ('night-laundry', 'Can I still get Night Laundry?', 'The edition is sold out. Email the studio to join the waiting list in case a print is returned.'),
  ('rain-chart-april', 'Is there a chart for other months?', 'Not yet. Ines plans one for October if it rains enough to be interesting.');

-- ---------- Listing fields (same as migrations/20261210120000_listing_fields.sql) ----------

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

-- ---------------------------------------------------------------
-- Final listing copy for the demo studio: studio text, every piece's product name,
-- description, concept and story, and the full set of questions and answers.
-- Titles, prices, sizes, editions, stock, links and dates are not touched.

update public.studio set
  about = $copy$Ines Halden makes small editions of risograph and screen prints about coastlines, weather and the hours when a town is half asleep. Most of them start within a walk of the studio door: the beach, the bakery across the road, the 5:40 bus. She prints every edition herself, then signs and numbers each print in pencil. When an edition is gone, it is not reprinted.$copy$,
  shipping = $copy$Every print is packed flat between two boards and sent within 3 working days. Shipping is a flat 12 USD to anywhere in the world, and free when you order two or more prints.$copy$,
  returns = $copy$You can return a print within 14 days if it arrives damaged or is not what you expected. If it arrived damaged, the studio pays the return postage.$copy$
where id = 1;

update public.pieces set
  product_name = $copy$Low Tide No. 1, risograph print, 30 x 40 cm$copy$,
  short_description = $copy$Bands of teal water pulling back from a sand flat, with one coral sun above. The teal deepens band by band towards the bottom of the sheet.$copy$,
  concept = $copy$The sea comes back every day, but never to the same line. This print is about things that return without repeating, and no two prints in the edition are quite alike either.$copy$,
  story = $copy$Ines walked the same beach at six every morning for a week and photographed the waterline each day. It never stopped in the same place twice. So she printed the three layers slightly out of line with each other, on purpose. Every print in the edition sits a little differently, the way the tide did.$copy$
where slug = 'low-tide-no-1';

update public.pieces set
  product_name = $copy$Low Tide No. 2, risograph print, 30 x 40 cm$copy$,
  short_description = $copy$The evening partner to No. 1: bands of navy water under a mint sky, with one pale moon.$copy$,
  concept = $copy$The same place at the other end of the day. It was made as a pair with No. 1, to show how much a view depends on the hour you look at it.$copy$,
  story = $copy$This is the same beach, twelve hours later. Ines was printing it on the day a storm cut the power, so the first ten prints dried by candlelight on a clothes line. She finished the edition when the lights came back. It has sold faster than any other print the studio has made.$copy$
where slug = 'low-tide-no-2';

update public.pieces set
  product_name = $copy$Harbour Wall, screen print, 50 x 70 cm$copy$,
  short_description = $copy$A long rust wall running at a slight angle across slate blue water. The largest print in the studio.$copy$,
  concept = $copy$Memory makes a place bigger, brighter and simpler than it was. This print takes memory's side.$copy$,
  story = $copy$The harbour wall in the town where Ines grew up was painted rust red every spring by whoever lost a bet at the fishing club. She drew it from memory, without a photograph. Her wall came out longer and redder than the real one, and she kept it that way. It is the largest print in the studio because the wall would not fit on anything smaller.$copy$
where slug = 'harbour-wall';

update public.pieces set
  product_name = $copy$First Bus, risograph print, 21 x 30 cm$copy$,
  short_description = $copy$One lit window on a dark bus, with a single passenger inside. The yellow light falls onto the road below.$copy$,
  concept = $copy$One small light in a sleeping town. It is for the people who are already up while everyone else is still in bed.$copy$,
  story = $copy$The 5:40 bus passes the studio most mornings with one passenger on board. Ines never learned who it was. She printed the lit window in a fluorescent yellow ink, which looks brighter than ordinary ink under a warm lamp in the evening.$copy$
where slug = 'first-bus';

update public.pieces set
  product_name = $copy$Bakery Light, risograph print, 21 x 30 cm$copy$,
  short_description = $copy$Warm orange light falling out of a doorway onto a pink pavement, under two dark windows.$copy$,
  concept = $copy$Some work gets done while everyone else is asleep. The print shows only the light. The baker is never seen.$copy$,
  story = $copy$The bakery across the road starts work at three in the morning. For a month its open door was the only light on the street. Ines drew this standing in her own doorway with a coffee. The first print of the edition went to the baker.$copy$
where slug = 'bakery-light';

update public.pieces set
  product_name = $copy$Night Laundry, screen print, 40 x 50 cm$copy$,
  short_description = $copy$Four cream sheets on a washing line against a violet sky, with a small red moon. This edition is sold out.$copy$,
  concept = $copy$Ordinary things look strange at night. Washing on a line becomes a row of sails.$copy$,
  story = $copy$Someone on the next roof hangs washing out at midnight. The sheets catch the street light and look like sails. Ines drew them from the studio window. All 30 prints in this edition have sold, and the studio keeps a waiting list in case one is returned.$copy$
where slug = 'night-laundry';

update public.pieces set
  product_name = $copy$Rain Chart, April, risograph print, 30 x 40 cm$copy$,
  short_description = $copy$Thirty columns of blue marks in three rows, one column for each day of April. The more it rained, the taller the column. Dry days are a bare grey line.$copy$,
  concept = $copy$A month of weather turned into a picture. The measuring was done by hand, and the mistakes are left in.$copy$,
  story = $copy$Ines kept a jam jar on the studio windowsill through April and measured the rain in it every evening. Each column in the print is one day. The tallest is the 14th, when the jar overflowed and she had to guess. She left the guess in.$copy$
where slug = 'rain-chart-april';

update public.pieces set
  product_name = $copy$Wind Study, screen print, 40 x 50 cm$copy$,
  short_description = $copy$Thirteen rows of green strokes on cream. The top row stands almost upright, and each row leans further to the right until the last lies almost flat.$copy$,
  concept = $copy$The wind made this drawing as much as Ines did. The strokes lean because the grass was leaning and, by the end, so was she.$copy$,
  story = $copy$Ines drew this on the headland during a gale warning, looking at the grass. She drew each row in one breath, working down the page as the wind got up. The last rows are almost flat because by then she could barely stand. Back in the studio she printed the drawing in one green over a cream ground.$copy$
where slug = 'wind-study';

delete from public.faqs;

insert into public.faqs (piece_slug, question, answer) values
  (null, $copy$Are the prints signed?$copy$, $copy$Yes. Every print is signed and numbered in pencil on the front, bottom right.$copy$),
  (null, $copy$Do prints come framed?$copy$, $copy$No. Prints are sold unframed so they can travel flat and arrive safely. Each listing gives the exact size, so you can choose a standard frame that fits.$copy$),
  (null, $copy$Will a sold-out edition be reprinted?$copy$, $copy$No. When an edition is gone, it is gone. You can email the studio to join the waiting list in case a print is returned.$copy$),
  (null, $copy$Can I visit the studio?$copy$, $copy$Yes, by arrangement on Saturdays. Email the studio first, because the stairs are steep and the room holds four people at most.$copy$),
  (null, $copy$What is the difference between a risograph and a screen print?$copy$, $copy$Both are printed one colour at a time, which is why the colours overlap a little at the edges. A risograph comes off a stencil machine and has a soft, slightly grainy finish. A screen print is pushed through a mesh screen by hand, on heavier paper, and the colour sits flatter and denser. Each listing says which one it is.$copy$),
  (null, $copy$How should I look after a print?$copy$, $copy$Frame it behind glass and hang it out of direct sunlight. Risograph inks fade faster in strong sun, the fluorescent yellow most of all.$copy$),
  ('low-tide-no-1', $copy$Why does my print look slightly different from the photo?$copy$, $copy$The three layers are printed slightly out of line with each other, on purpose. Printers call this out of register. It means each print in the edition is a little different, so yours will not match the photo exactly.$copy$),
  ('low-tide-no-2', $copy$Is this a pair with Low Tide No. 1?$copy$, $copy$Yes. They are the same size and the same paper, and they were made to hang side by side, with No. 1 on the left.$copy$),
  ('harbour-wall', $copy$What frame fits Harbour Wall?$copy$, $copy$It is 50 x 70 cm, which is a standard frame size. You do not need a mount, because the print has its own 3 cm border.$copy$),
  ('harbour-wall', $copy$What is the artist's proof in the auction?$copy$, $copy$Before printing an edition, Ines makes a few test prints to get the colours right, and keeps the best one. That is the artist's proof. It is signed and marked A/P instead of a number, and it is not one of the 25 in the edition. The listing shows when the auction opens.$copy$),
  ('first-bus', $copy$Does the yellow really glow?$copy$, $copy$It is a fluorescent ink, so it looks brighter than ordinary ink, most of all under a warm lamp. It does not glow in the dark.$copy$),
  ('bakery-light', $copy$Does Bakery Light go with First Bus?$copy$, $copy$They were not made as a pair, but they hang well together. Both are from the Half Asleep series and they are the same size and paper.$copy$),
  ('night-laundry', $copy$Can I still get Night Laundry?$copy$, $copy$Not at the moment. The edition is sold out. Email the studio to join the waiting list in case a print is returned.$copy$),
  ('rain-chart-april', $copy$How do I read the chart?$copy$, $copy$Like a calendar: left to right, top to bottom, ten days to a row. Each column is one day, and a taller column means more rain. Nine days have no blue at all, because it did not rain.$copy$),
  ('rain-chart-april', $copy$Is there a chart for other months?$copy$, $copy$Not yet. Ines plans one for October, if it rains enough to be interesting.$copy$),
  ('wind-study', $copy$Which way up does Wind Study hang?$copy$, $copy$Upright strokes at the top, flat ones at the bottom. If in doubt, the signature goes bottom right.$copy$);


-- ---------------------------------------------------------------
-- A public Storage bucket for the product images. Anyone can view the images;
-- nobody can upload, change or delete through the public key (no write policies).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('art', 'art', true, 5242880, array['image/svg+xml', 'image/png', 'image/jpeg', 'image/webp'])
on conflict (id) do update set public = excluded.public, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

comment on column public.pieces.image_path is 'File name of the product image in the public Storage bucket "art".';
-- The prints were redrawn in an abstract ink style. The new files sit in the
-- "v2" folder of the "art" bucket, so nobody is shown an old cached picture.
update public.pieces set image_path = 'v2/' || slug || '.svg' where image_path not like 'v2/%';
-- The owner marks the pieces to recommend first. The welcome guide in the
-- AI chat connection shows these.
alter table public.pieces add column if not exists featured boolean not null default false;
comment on column public.pieces.featured is 'True for pieces the studio recommends first in the welcome guide.';
update public.pieces set featured = slug in ('low-tide-no-2', 'harbour-wall', 'first-bus');
-- The prints were redrawn as ink marbling, like the page header. New files are
-- in the "v3" folder of the "art" bucket. Descriptions and the few lines of
-- copy that described the old pictures are brought in line with the new ones.

update public.pieces set image_path = 'v3/' || slug || '.jpg';

update public.pieces set short_description = $c$Teal ink pooling across the lower half of a sand-coloured sheet, thinning to pale ripples as it rises, with one coral sun above.$c$ where slug = 'low-tide-no-1';
update public.pieces set short_description = $c$The evening partner to No. 1: navy ink marbled under a mint sky, with one pale moon.$c$ where slug = 'low-tide-no-2';
update public.pieces set short_description = $c$A long streak of rust running at a slight angle across marbled slate blue. The largest print in the studio.$c$ where slug = 'harbour-wall';
update public.pieces set short_description = $c$One yellow light in a field of marbled charcoal, with a faint glow falling below it.$c$ where slug = 'first-bus';
update public.pieces set short_description = $c$A tall orange flare rising out of marbled pink into charcoal.$c$ where slug = 'bakery-light';
update public.pieces set short_description = $c$Cream veils hanging down through violet, with a small red moon. This edition is sold out.$c$ where slug = 'night-laundry';
update public.pieces set short_description = $c$Blue ink running down a pale grey sheet in long drips, heavier towards the bottom.$c$ where slug = 'rain-chart-april';
update public.pieces set short_description = $c$Green ink swept across cream at a lean, thin at the top and heavy at the bottom.$c$ where slug = 'wind-study';

update public.pieces set concept = $c$Ordinary things look strange at night. Washing on a line becomes a row of pale veils.$c$ where slug = 'night-laundry';
update public.pieces set story = $c$Ines kept a jam jar on the studio windowsill through April and measured the rain in it every evening. The print lets blue ink run down the sheet the way the month ran down the window. The heaviest run is for the 14th, when the jar overflowed and she had to guess. She left the guess in.$c$ where slug = 'rain-chart-april';
update public.pieces set story = $c$Ines made this on the headland during a gale warning, looking at the grass. She pulled each stroke in one breath, working down the sheet as the wind got up. The lowest strokes are almost flat because by then she could barely stand. Back in the studio she printed it in one green over a cream ground.$c$ where slug = 'wind-study';

update public.faqs set question = $c$How do I read it?$c$, answer = $c$Loosely. It is a picture of a month of rain, not a table: more blue means more rain, and the pale gaps are the dry days.$c$ where piece_slug = 'rain-chart-april' and question = 'How do I read the chart?';
update public.faqs set answer = $c$Thin strokes at the top, heavy ones at the bottom. If in doubt, the signature goes bottom right.$c$ where piece_slug = 'wind-study';

