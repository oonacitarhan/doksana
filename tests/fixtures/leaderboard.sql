-- Yalnız yalıtılmış test DB'si: gerçek yayın veya ölçülmüş puan değildir.
create schema doksana_test;
revoke all on schema doksana_test from public;
insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
select (clock_timestamp() at time zone 'Europe/Istanbul')::date-n,'leaderboard-test-v1',false from generate_series(2,3)n;
insert into doksana_game.daily_questions(publication_id,position,question_version_id)
select p.id,n,('90000000-0000-4000-8000-00000000000'||n)::uuid
from doksana_game.daily_publications p cross join generate_series(1,5)n where p.scoring_version='leaderboard-test-v1';
update doksana_game.daily_publications set status='published' where scoring_version='leaderboard-test-v1';
create function doksana_test.scored_player(p_name text,p_score integer,p_day date,
  p_account boolean default true,p_mode text default 'official',p_finalize boolean default true) returns text
language plpgsql set search_path='' as $$
declare owner_hash text; player uuid; publication doksana_game.daily_publications; round_key uuid; answer_id uuid;
  points_left integer:=p_score; score integer; n integer;
begin
  if p_account then
    owner_hash:=public.doksana_link_account(gen_random_uuid(),null,null)->>'owner_hash';
    if p_name is not null then perform public.doksana_set_nickname(owner_hash,p_name); end if;
  else
    owner_hash:=encode(sha256(convert_to(gen_random_uuid()::text,'UTF8')),'hex');
    insert into doksana_game.guests(session_hash)values(owner_hash);
  end if;
  select id into player from doksana_game.guests where session_hash=owner_hash;
  select * into publication from doksana_game.daily_publications where play_date=p_day;
  insert into doksana_game.rounds(guest_id,mode,publication_id,closes_at,open_request_id)
    values(player,p_mode,publication.id,case when p_mode='official' then publication.closes_at end,
      case when p_mode='practice' then gen_random_uuid() end) returning id into round_key;
  for n in 1..5 loop
    score:=case when n=1 and points_left%100>0 then points_left%100 else least(100,points_left) end;
    answer_id:=null;
    if score>0 then
      select id into answer_id from doksana_content.answers where question_version_id=('90000000-0000-4000-8000-00000000000'||n)::uuid and rarity_tier=score/20 limit 1;
    end if;
    insert into doksana_game.round_questions(round_id,position,question_version_id,status,points,accepted_answer_id,started_at,deadline,finalized_at)
      values(round_key,n,('90000000-0000-4000-8000-00000000000'||n)::uuid,
        case when score>0 then 'goal' when p_finalize then 'expired' else 'ready' end,score,answer_id,
        case when score>0 then publication.opens_at+interval '1 second' end,
        case when score>0 then publication.opens_at+interval '31 seconds' end,
        case when score>0 then publication.opens_at+interval '2 seconds' when p_finalize then publication.closes_at end);
    points_left:=points_left-score;
  end loop;
  if p_finalize then perform doksana_game.reconcile_round(round_key,clock_timestamp()); end if;
  return owner_hash;
end;
$$;
