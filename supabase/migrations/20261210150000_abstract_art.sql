-- The prints were redrawn in an abstract ink style. The new files sit in the
-- "v2" folder of the "art" bucket, so nobody is shown an old cached picture.
update public.pieces set image_path = 'v2/' || slug || '.svg' where image_path not like 'v2/%';
