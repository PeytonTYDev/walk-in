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
