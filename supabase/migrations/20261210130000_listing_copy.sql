-- Final listing copy for the demo studio: studio text, every piece's product name,
-- description, concept and story, and the full set of questions and answers.
-- Titles, prices, sizes, editions, stock, links and dates are not touched.

begin;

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
  story = $copy$Ines drew this on the headland during a gale warning, looking at the grass. She drew each row in one breath, working down the page as the wind got up. The last rows are almost flat because by then she could barely stand. Back in the studio she printed the drawing in a single green.$copy$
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

commit;
