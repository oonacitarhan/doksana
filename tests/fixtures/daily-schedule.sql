-- Yalnız geçici test ortamı: dün, bugün ve yarın için sentetik beşli.
begin;
insert into doksana_game.daily_publications(play_date, scoring_version, is_demo)
select (clock_timestamp() at time zone 'Europe/Istanbul')::date + n, 'synthetic-v1', true
from generate_series(-1, 1) n;
insert into doksana_game.daily_questions(publication_id, position, question_version_id)
select p.id, n, ('90000000-0000-4000-8000-00000000000' || n)::uuid
from doksana_game.daily_publications p cross join generate_series(1, 5) n
where p.scoring_version = 'synthetic-v1' and p.status = 'draft';
update doksana_game.daily_publications set status = 'published'
where scoring_version = 'synthetic-v1' and status = 'draft';
commit;
