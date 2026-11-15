begin;
-- Tarihsel paketlerde aynı konuya verilmiş farklı grup adlarını seçimde birleştir.
create function doksana_content.selection_group(p_group text,p_prompt text) returns text
language sql immutable set search_path='' as $$
  select case
    when p_prompt ~* '(kadro|ilk 11|listes)' or p_group like 'kulup-%'
      or p_group in ('milli-turnuva-kadrosu','gs-2013-liste','milli-2002','milli-2008','milli-2024','milli-2000','milli-2003') then 'kadro'
    when p_group in ('ilk-sezon','lig-nostalji') then 'ilk-sezon'
    when p_group in ('ust-sira','lig-derece') then 'ust-sira'
    when p_group in ('sehir','lig-istanbul') then 'sehir'
    when p_group in ('euro-golculeri','milli-euro-gol') then 'euro-golculeri'
    when p_group in ('gs-avrupa-rakipleri','avrupa-gs') then 'gs-avrupa-rakipleri'
    else p_group end;
$$;
revoke all on function doksana_content.selection_group(text,text) from public,anon,authenticated,service_role;
-- Her çağrı en yakın boş günü doldurur. Mevcut taslak ve yayınlar kullanıcıya aittir.
create function public.doksana_auto_schedule() returns jsonb
language plpgsql security definer set search_path='' as $$
declare day date; target uuid; version_ids uuid[]; item record; n integer:=0; pending boolean;
begin
  if not pg_try_advisory_xact_lock(hashtextextended('doksana:auto-schedule',4195)) then
    return jsonb_build_object('task','schedule','processed',0,'remaining',true,'busy',true,'counts','{}'::jsonb);
  end if;
  -- Saat, kilit alındıktan sonra İstanbul gününden hesaplanır; geçmiş gün üretilmez.
  select d::date into day from generate_series(
    (clock_timestamp() at time zone 'Europe/Istanbul')::date::timestamp,
    ((clock_timestamp() at time zone 'Europe/Istanbul')::date+7)::timestamp,interval '1 day') d
    where not exists(select 1 from doksana_game.daily_publications p where p.play_date=d::date)
    order by d limit 1;
  if day is not null then
    -- Unique gün kısıtı, yönetimin aynı anda planladığı güne ikinci yayın eklenmesini önler.
    insert into doksana_game.daily_publications(play_date,scoring_version,is_demo)
      values(day,'v1',false) on conflict(play_date) do nothing returning id into target;
    if target is not null then
      with latest as materialized (
        select q.key,doksana_content.selection_group(q.pool_group,v.prompt) as selection_group,v.id
        from doksana_content.questions q cross join lateral(
          select * from doksana_content.question_versions where question_key=q.key order by revision desc limit 1)v
        where q.pool_group<>'prototype' and cardinality(doksana_content.publication_issues(v.id))=0
      ), usage as (
        select v.question_key,max(p.play_date) as last_used
        from doksana_game.daily_questions d join doksana_game.daily_publications p on p.id=d.publication_id
        join doksana_content.question_versions v on v.id=d.question_version_id
        where not p.is_demo group by v.question_key
      ), group_usage as (
        select doksana_content.selection_group(q.pool_group,v.prompt) as selection_group,max(p.play_date) as last_group_used
        from doksana_game.daily_questions d join doksana_game.daily_publications p on p.id=d.publication_id
        join doksana_content.question_versions v on v.id=d.question_version_id
        join doksana_content.questions q on q.key=v.question_key
        where not p.is_demo group by doksana_content.selection_group(q.pool_group,v.prompt)
      ), ranked as (
        select c.*,u.last_used,g.last_group_used,md5(day::text||':'||c.key) as tie,
          row_number() over(partition by c.selection_group order by u.last_used nulls first,md5(day::text||':'||c.key)) as group_rank
        from latest c left join usage u on u.question_key=c.key left join group_usage g on g.selection_group=c.selection_group
      ), chosen as (
        select id from ranked where selection_group<>'kadro' or group_rank=1
        order by group_rank,last_group_used nulls first,last_used nulls first,tie limit 5
      ) select array_agg(id order by md5(day::text||':'||id::text)) into version_ids from chosen;
      if cardinality(version_ids)=5 then
        -- Düzenlemeyle yarışırsa güncel, kilitli sürümün yayın koşulları yeniden denetlenir.
        for item in select id,question_key,revision from doksana_content.question_versions
          where id=any(version_ids) order by id for update loop
          if exists(select 1 from doksana_content.question_versions where question_key=item.question_key and revision>item.revision) then
            raise exception 'Otomatik seçim sırasında soru sürümü değişti; sonraki görev yeniden deneyecek.';
          end if;
          perform doksana_admin.prepare_question(item.id);
          if cardinality(doksana_content.publication_issues(item.id))>0 then
            raise exception 'Otomatik seçilen sorunun yayın koşulları değişti.';
          end if;
          update doksana_content.question_versions set status='published',editor_revision=editor_revision+1
            where id=item.id and status='draft';
        end loop;
        -- İşlem gün sınırına denk gelirse geçmiş güne yayın bırakma.
        if day<(clock_timestamp() at time zone 'Europe/Istanbul')::date then
          raise exception 'Gün değişti; otomatik seçim yeniden denenecek.';
        end if;
        insert into doksana_game.daily_questions(publication_id,position,question_version_id)
          select target,ordinality,id from unnest(version_ids) with ordinality as selected(id,ordinality);
        update doksana_game.daily_publications set status='published' where id=target;
        insert into doksana_admin.audit(action,target_id,before_value,after_value,reason)
          values('auto_schedule',target,null,jsonb_build_object('day',day,'version_ids',to_jsonb(version_ids)),
            'Günlük beşli otomatik seçildi; önceki yayınlar korundu.');
        n:=1;
      else
        -- Eksik havuzda boş bir takvim kaydı oluşturma; cron sonra tekrar dener.
        delete from doksana_game.daily_publications where id=target;
      end if;
    end if;
  end if;
  pending:=exists(select 1 from generate_series(
    (clock_timestamp() at time zone 'Europe/Istanbul')::date::timestamp,
    ((clock_timestamp() at time zone 'Europe/Istanbul')::date+7)::timestamp,interval '1 day') d
    where not exists(select 1 from doksana_game.daily_publications p where p.play_date=d::date));
  insert into doksana_ops.runs(task,processed,remaining,counts)
    values('schedule',n,pending,jsonb_build_object('publications',n));
  return jsonb_build_object('task','schedule','processed',n,'remaining',pending,'busy',false,
    'counts',jsonb_build_object('publications',n));
end;$$;
revoke all on function public.doksana_auto_schedule() from public,anon,authenticated;
grant execute on function public.doksana_auto_schedule() to service_role;
-- Otomatik yayın da işletim panelinde izlenir; eksik gün ufku seçimle aynıdır.
create or replace function public.doksana_operations(p_hash text) returns jsonb
language plpgsql security definer set search_path='' as $$
declare today date:=(clock_timestamp() at time zone 'Europe/Istanbul')::date;
begin
  perform doksana_admin.require_admin(p_hash);
  return jsonb_build_object(
    'checked_at',clock_timestamp(),
    'database_bytes',pg_database_size(current_database()),
    'expired_submissions',(select count(*)from(select 1 from doksana_game.submissions where expires_at<=clock_timestamp()limit 1001)s),
    'overdue_guests',(select count(*)from(select 1 from doksana_game.guests g where last_seen_at<=clock_timestamp()-interval '30 days'
      and not exists(select 1 from doksana_auth.accounts a where a.player_id=g.id)limit 1001)s),
    'pending_deletions',(select count(*)from(select 1 from doksana_auth.deletions limit 1001)s),
    'closed_rounds',(select count(*)from(select 1 from doksana_game.rounds r where mode='official'and closes_at<=clock_timestamp()
      and not exists(select 1 from doksana_game.official_results o where o.round_id=r.id)limit 1001)s),
    'missing_days',(select coalesce(jsonb_agg(today+n order by n),'[]'::jsonb)from generate_series(0,7)n
      where not exists(select 1 from doksana_game.daily_publications p where p.play_date=today+n and p.status='published'and not p.is_demo)),
    'tasks',(select jsonb_agg(jsonb_build_object('task',job.name,'completed_at',completed_at,'remaining',coalesce(remaining,false))order by job.name)
      from unnest(array['schedule','close_official','retention','rates','guests'])as job(name)
      left join lateral(select r.completed_at,r.remaining from doksana_ops.runs r where r.task=job.name order by r.completed_at desc limit 1)latest on true)
  );
end;
$$;
revoke all on function public.doksana_operations(text) from public,anon,authenticated;
grant execute on function public.doksana_operations(text) to service_role;
notify pgrst,'reload schema';
commit;
