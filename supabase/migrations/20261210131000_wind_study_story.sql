-- Wind Study is a two-layer print (green on cream), so the story must not say "a single green".
update public.pieces set
  story = $copy$Ines drew this on the headland during a gale warning, looking at the grass. She drew each row in one breath, working down the page as the wind got up. The last rows are almost flat because by then she could barely stand. Back in the studio she printed the drawing in one green over a cream ground.$copy$
where slug = 'wind-study';
