-- Preserve existing foreign relations records.
insert into public.content(key,value) values ('foreign','[{"title": "Asian Pasific Federation (APF)", "date": "", "text": "Federation of Mahawangsa merupakan negara ahli Asian Pasific Federation (APF).", "text_en": "Federation of Mahawangsa is a member state of the Asian Pasific Federation (APF).", "image": "assets/institutions/apf.webp", "url": ""}]'::jsonb)
on conflict (key) do update set value = coalesce(public.content.value,'[]'::jsonb) || excluded.value
where not exists (select 1 from jsonb_array_elements(public.content.value) r where r->>'title' = 'Asian Pasific Federation (APF)');
