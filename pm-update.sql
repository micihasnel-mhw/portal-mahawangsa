-- Run only to set the confirmed Prime Minister in an existing database.
insert into public.content(key,value) values ('primeMinister',to_jsonb('YAB Tok Mat'::text))
on conflict (key) do update set value=excluded.value;
