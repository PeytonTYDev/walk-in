-- The owner marks the pieces to recommend first. The welcome guide in the
-- AI chat connection shows these.
alter table public.pieces add column if not exists featured boolean not null default false;
comment on column public.pieces.featured is 'True for pieces the studio recommends first in the welcome guide.';
update public.pieces set featured = slug in ('low-tide-no-2', 'harbour-wall', 'first-bus');
