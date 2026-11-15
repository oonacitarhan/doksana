begin;
-- K58: Günlük otomatik seçimde en az 15 gerçek cevap; eski oyun/sürümler değişmez.
create or replace function public.doksana_auto_schedule() returns jsonb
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
        where q.pool_group<>'prototype' and (select count(*) from doksana_content.answers where question_version_id=v.id)>=15
          and cardinality(doksana_content.publication_issues(v.id))=0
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
        select id from ranked where group_rank=1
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
          if (select count(*) from doksana_content.answers where question_version_id=item.id)<15
            or cardinality(doksana_content.publication_issues(item.id))>0 then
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
notify pgrst,'reload schema';
commit;
