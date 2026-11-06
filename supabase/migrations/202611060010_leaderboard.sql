begin;
create function doksana_auth.nickname_key(value text) returns text
language sql immutable strict set search_path='' as $$
  select lower(translate(normalize(value,NFC),'ÇĞIİÖŞÜçğıöşü','cgiiosucgiosu') collate "C");
$$;
create table doksana_auth.profiles (
  player_id uuid primary key references doksana_auth.accounts(player_id) on delete cascade,
  display_name text not null check (display_name=normalize(display_name,NFC) and length(display_name) between 3 and 24
    and display_name collate "C" ~ '^[A-Za-z0-9_ÇĞİÖŞÜçğıöşü]+$'),
  nickname_key text collate "C" generated always as (doksana_auth.nickname_key(display_name)) stored unique,
  updated_at timestamptz not null default clock_timestamp()
);
alter table doksana_auth.profiles enable row level security;
revoke all on doksana_auth.profiles from public,anon,authenticated,service_role;
create function public.doksana_profile(p_hash text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare player uuid;
begin
  player:=doksana_game.require_account(p_hash);
  return jsonb_build_object('nickname',(select display_name from doksana_auth.profiles where player_id=player));
end;
$$;
create function public.doksana_set_nickname(p_hash text,p_nickname text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare player uuid; name text;
begin
  player:=doksana_game.require_account(p_hash);
  name:=btrim(normalize(p_nickname,NFC));
  if name is null or length(name) not between 3 and 24 or name collate "C" !~ '^[A-Za-z0-9_ÇĞİÖŞÜçğıöşü]+$' then
    raise sqlstate 'PT400' using message='Takma ad 3–24 karakter olmalı; Türkçe harf, rakam ve alt çizgi kullanılabilir.';
  end if;
  insert into doksana_auth.profiles as p(player_id,display_name) values(player,name)
    on conflict(player_id) do update set display_name=excluded.display_name,updated_at=clock_timestamp()
    where p.display_name is distinct from excluded.display_name;
  return jsonb_build_object('nickname',name);
exception when unique_violation then
  raise sqlstate 'PT409' using message='Bu takma ad kullanılıyor. Başka bir ad seçin.';
end;
$$;

-- İlk kapanış okuması en fazla 100 hesap turunu kesinleştirir. Eksik sonuç varsa
-- kısmi bir sıralama sunulmaz; sonraki istek kalan gruptan devam eder.
create function doksana_game.leaderboard_context(p_day date) returns jsonb
language plpgsql set search_path='' as $$
declare day date:=coalesce(p_day,(clock_timestamp() at time zone 'Europe/Istanbul')::date);
  publication doksana_game.daily_publications; item record; ready boolean:=true;
begin
  if day>(clock_timestamp() at time zone 'Europe/Istanbul')::date then
    raise insufficient_privilege using message='Gelecek günün sıralaması kapalıdır.';
  end if;
  select * into publication from doksana_game.daily_publications where play_date=day and status='published';
  if not found or publication.is_demo then
    return jsonb_build_object('available',false,'reason',case when publication.is_demo then 'demo' else 'unpublished' end,
      'play_date',day,'server_now',clock_timestamp());
  end if;
  if clock_timestamp()>=publication.closes_at then
    for item in select r.id,g.session_hash from doksana_game.rounds r
      join doksana_game.guests g on g.id=r.guest_id join doksana_auth.accounts a on a.player_id=g.id
      where r.publication_id=publication.id and r.mode='official'
        and not exists(select 1 from doksana_game.official_results o where o.round_id=r.id)
      order by r.id limit 100 for update of r skip locked loop
      perform doksana_game.lock_owned(item.session_hash,item.id);
      perform doksana_game.reconcile_round(item.id,clock_timestamp());
    end loop;
    ready:=not exists(select 1 from doksana_game.rounds r join doksana_auth.accounts a on a.player_id=r.guest_id
      where r.publication_id=publication.id and r.mode='official'
        and not exists(select 1 from doksana_game.official_results o where o.round_id=r.id));
  end if;
  return jsonb_build_object('available',true,'ready',ready,'publication_id',publication.id,'play_date',day,'server_now',clock_timestamp());
end;
$$;
create function doksana_game.ranked_players(p_publication uuid)
returns table(player_id uuid,rank bigint,nickname text,nickname_key text,total_points smallint)
language sql stable set search_path='' as $$
  select r.guest_id,rank() over(order by o.total_points desc),p.display_name,p.nickname_key,o.total_points
    from doksana_game.official_results o join doksana_game.rounds r on r.id=o.round_id
    join doksana_auth.accounts a on a.player_id=r.guest_id join doksana_auth.profiles p on p.player_id=a.player_id
    join doksana_game.daily_publications d on d.id=r.publication_id
    where r.publication_id=p_publication and r.mode='official' and d.status='published' and not d.is_demo;
$$;
create function public.doksana_leaderboard(p_day date) returns jsonb
language plpgsql security definer set search_path='' as $$
declare context jsonb; base jsonb;
begin
  context:=doksana_game.leaderboard_context(p_day);
  base:=jsonb_build_object('available',context->'available','play_date',context->'play_date','server_now',context->'server_now');
  if not (context->>'available')::boolean then return base||jsonb_build_object('reason',context->'reason'); end if;
  if not (context->>'ready')::boolean then return base||jsonb_build_object('ready',false); end if;
  return base||jsonb_build_object('ready',true,
    'total_players',(select count(*) from doksana_game.ranked_players((context->>'publication_id')::uuid)),
    'entries',coalesce((select jsonb_agg(jsonb_build_object('rank',rank,'nickname',nickname,'total_points',total_points) order by total_points desc,nickname_key collate "C")
      from (select * from doksana_game.ranked_players((context->>'publication_id')::uuid) order by total_points desc,nickname_key collate "C" limit 50) ranked),'[]'::jsonb));
end;
$$;
create function public.doksana_my_rank(p_hash text,p_day date) returns jsonb
language plpgsql security definer set search_path='' as $$
declare player uuid; context jsonb; item record;
begin
  player:=doksana_game.require_account(p_hash);
  context:=doksana_game.leaderboard_context(p_day);
  if not (context->>'available')::boolean then return jsonb_build_object('eligible',false,'reason',context->>'reason','play_date',context->>'play_date'); end if;
  if not (context->>'ready')::boolean then return jsonb_build_object('eligible',false,'reason','updating','play_date',context->>'play_date'); end if;
  if not exists(select 1 from doksana_auth.profiles where player_id=player) then
    return jsonb_build_object('eligible',false,'reason','nickname','play_date',context->>'play_date');
  end if;
  select * into item from doksana_game.ranked_players((context->>'publication_id')::uuid) where player_id=player;
  if not found then return jsonb_build_object('eligible',false,'reason','not_finished','play_date',context->>'play_date'); end if;
  return jsonb_build_object('eligible',true,'play_date',context->>'play_date','rank',item.rank,'nickname',item.nickname,'total_points',item.total_points);
end;
$$;
revoke all on function doksana_auth.nickname_key(text) from public,anon,authenticated,service_role;
revoke all on all functions in schema doksana_game from public,anon,authenticated,service_role;
revoke all on function public.doksana_profile(text),public.doksana_set_nickname(text,text),
  public.doksana_leaderboard(date),public.doksana_my_rank(text,date) from public,anon,authenticated;
grant execute on function public.doksana_profile(text),public.doksana_set_nickname(text,text),
  public.doksana_leaderboard(date),public.doksana_my_rank(text,date) to service_role;
notify pgrst,'reload schema';
commit;
