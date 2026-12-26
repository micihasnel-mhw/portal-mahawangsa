-- Replaces only ranks and army roster. Back up existing rows first.
begin;
insert into public.content(key,value) values
('ranks','["RECRUIT", "PRIVATE", "LANCE CORPORAL", "CORPORAL", "SERGEANT", "STAFF SERGEANT", "WARRANT OFFICER", "SECOND LIEUTENANT", "LIEUTENANT", "CAPTAIN", "MAJOR", "LT. COLONEL", "COLONEL", "BRIGADIER GENERAL", "MAJOR GENERAL", "LT. GENERAL", "GENERAL", "FIELD MARSHAL", "GRAND FIELD MARSHAL"]'::jsonb),
('army','[["Sir Luriaz", "GRAND FIELD MARSHAL"], ["Elrich K. Eisenhartd", "FIELD MARSHAL"], ["Tok Mat", "GENERAL"], ["Rajawali", "GENERAL"], ["Wak Jenal", "GENERAL"], ["Qai Ruca", "LT. GENERAL"], ["Cing", "MAJOR GENERAL"], ["MikiMiki", "MAJOR GENERAL"], ["Mici", "MAJOR GENERAL"], ["Dr Wan", "MAJOR GENERAL"], ["Nexiel", "BRIGADIER GENERAL"], ["Newrose", "COLONEL"], ["Dandy Dahlia", "COLONEL"], ["Vosenso", "COLONEL"], ["Laksamana Hayreddin Barbarossa", "COLONEL"], ["Luke", "LT. COLONEL"], ["Abe Amieroll the Bear", "LT. COLONEL"], ["Pokcik Em", "MAJOR"], ["Azrix", "MAJOR"], ["AMJ", "MAJOR"], ["Mizzda", "MAJOR"], ["Jordan", "CAPTAIN"], ["Noel Zaiden", "SECOND LIEUTENANT"], ["Mizzda", "SERGEANT"]]'::jsonb)
on conflict (key) do update set value=excluded.value;
commit;
