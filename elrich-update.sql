-- Back up public.content before running. Existing audit history is preserved.
begin;
-- Preserve a portrait already saved under the correct spelling if both keys exist.
update public.content
set value = value - 'person:Elrich K. Eisenhardt'
where key = 'media' and jsonb_typeof(value) = 'object'
  and value ? 'person:Elrich K. Eisenhardt'
  and value ? 'person:Elrich K. Eisenhartd';
update public.content
set value = replace(value::text, 'Elrich K. Eisenhardt', 'Elrich K. Eisenhartd')::jsonb
where strpos(value::text, 'Elrich K. Eisenhardt') > 0;
commit;
