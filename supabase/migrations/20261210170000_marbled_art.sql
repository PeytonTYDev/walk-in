-- The prints were redrawn as ink marbling, like the page header. New files are
-- in the "v3" folder of the "art" bucket. Descriptions and the few lines of
-- copy that described the old pictures are brought in line with the new ones.
begin;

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

commit;
