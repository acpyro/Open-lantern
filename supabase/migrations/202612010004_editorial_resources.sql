begin;
-- Reference records are immutable for browser clients; create a new record rather than changing a shared citation.
grant insert(id,title,author_credit,url,license_note) on public.sources to authenticated;
grant insert(chapter_id,source_id), delete on public.chapter_sources to authenticated;
grant insert(id,chapter_id,prompt,answer,explanation) on public.assessments to authenticated;
grant update(prompt,answer,explanation), delete on public.assessments to authenticated;
create policy sources_staff_read on public.sources for select to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy sources_staff_insert on public.sources for insert to authenticated with check(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and length(trim(title)) between 1 and 500 and length(trim(license_note)) between 10 and 4000
 and (url is null or (url like 'https://%' and length(url)<=3000))
);
create policy chapter_sources_staff_insert on public.chapter_sources for insert to authenticated with check(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and exists(select 1 from public.chapters c join public.editions e on e.id=c.edition_id where c.id=chapter_id and not e.is_public and e.review_status='ai-assisted-draft')
);
create policy chapter_sources_staff_delete on public.chapter_sources for delete to authenticated using(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and exists(select 1 from public.chapters c join public.editions e on e.id=c.edition_id where c.id=chapter_id and not e.is_public and e.review_status='ai-assisted-draft')
);
create policy assessments_staff_insert on public.assessments for insert to authenticated with check(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and exists(select 1 from public.chapters c join public.editions e on e.id=c.edition_id where c.id=chapter_id and not e.is_public and e.review_status='ai-assisted-draft')
 and length(trim(prompt)) between 1 and 10000 and length(trim(answer)) between 1 and 20000 and length(trim(explanation)) between 1 and 30000
);
create policy assessments_staff_update on public.assessments for update to authenticated using(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and exists(select 1 from public.chapters c join public.editions e on e.id=c.edition_id where c.id=chapter_id and not e.is_public and e.review_status='ai-assisted-draft')
) with check(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and exists(select 1 from public.chapters c join public.editions e on e.id=c.edition_id where c.id=chapter_id and not e.is_public and e.review_status='ai-assisted-draft')
 and length(trim(prompt)) between 1 and 10000 and length(trim(answer)) between 1 and 20000 and length(trim(explanation)) between 1 and 30000
);
create policy assessments_staff_delete on public.assessments for delete to authenticated using(
 exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))
 and exists(select 1 from public.chapters c join public.editions e on e.id=c.edition_id where c.id=chapter_id and not e.is_public and e.review_status='ai-assisted-draft')
);
-- Lock the edition row during child changes, so review submission and edits cannot race.
create function editorial_private.guard_chapter_resource() returns trigger language plpgsql security definer set search_path='' as $$
declare target public.editions%rowtype; cid text;
begin
 if tg_op='DELETE' then cid=old.chapter_id; else cid=new.chapter_id; end if;
 if auth.uid() is not null then
  if not exists(select 1 from public.editorial_members m where m.user_id=auth.uid()) then raise exception 'Editorial membership required'; end if;
  select e.* into target from public.editions e join public.chapters c on c.edition_id=e.id where c.id=cid for update of e;
  if not found or target.is_public or target.review_status<>'ai-assisted-draft' then raise exception 'Only private drafts may be edited'; end if;
 end if;
 if tg_op='DELETE' then return old; end if;
 return new;
end $$;
revoke all on function editorial_private.guard_chapter_resource() from public,anon,authenticated;
create trigger guard_assessment_edit before insert or update or delete on public.assessments for each row execute function editorial_private.guard_chapter_resource();
create trigger guard_reference_edit before insert or delete on public.chapter_sources for each row execute function editorial_private.guard_chapter_resource();
commit;