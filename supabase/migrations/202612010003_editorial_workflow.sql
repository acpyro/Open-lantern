begin;
create schema if not exists editorial_private;
revoke all on schema editorial_private from public,anon,authenticated;
create table public.editorial_members (
 user_id uuid primary key references auth.users(id) on delete cascade,
 role text not null check(role in ('editor','publisher')),
 added_at timestamptz not null default now()
);
alter table public.editorial_members enable row level security;
revoke all on public.editorial_members from public,anon,authenticated;
grant select on public.editorial_members to authenticated;
create policy member_self on public.editorial_members for select to authenticated using(user_id=(select auth.uid()));
alter table public.editorial_reviews add column reviewer_id uuid references auth.users(id) on delete set null;
create table public.chapter_revisions (
 id bigint generated always as identity primary key,
 chapter_id text not null references public.chapters(id),
 edition_id text not null references public.editions(id),
 title text not null,
 body text not null,
 position integer not null,
 changed_by uuid references auth.users(id) on delete set null,
 saved_at timestamptz not null default now()
);
alter table public.chapter_revisions enable row level security;
revoke all on public.chapter_revisions from public,anon,authenticated;
grant select on public.chapter_revisions to authenticated;
create index chapter_revisions_chapter_idx on public.chapter_revisions(chapter_id,id desc);
create index chapter_revisions_edition_idx on public.chapter_revisions(edition_id);
create index chapter_revisions_actor_idx on public.chapter_revisions(changed_by);
create index editorial_reviews_actor_idx on public.editorial_reviews(reviewer_id);
create policy revisions_staff_read on public.chapter_revisions for select to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
grant select on public.editorial_reviews to authenticated;
grant insert(edition_id,notes,reviewer_id) on public.editorial_reviews to authenticated;
grant usage on sequence public.editorial_reviews_id_seq to authenticated;
create policy reviews_staff_read on public.editorial_reviews for select to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy reviews_publisher_insert on public.editorial_reviews for insert to authenticated with check(
 reviewer_id=(select auth.uid()) and length(trim(notes))>=20
 and exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()) and m.role='publisher')
 and exists(select 1 from public.editions e where e.id=edition_id and e.review_status='in-review' and not e.is_public)
);
create policy books_staff_read on public.books for select to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy editions_staff_read on public.editions for select to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy chapters_staff_read on public.chapters for select to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
grant insert(id,department_id,title,author_credit) on public.books to authenticated;
grant insert(id,book_id,version,review_status,is_public,license_note) on public.editions to authenticated;
grant update(review_status,is_public,license_note) on public.editions to authenticated;
grant insert(id,edition_id,position,title,body) on public.chapters to authenticated;
grant update(position,title,body) on public.chapters to authenticated;
create policy books_staff_insert on public.books for insert to authenticated with check(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy editions_staff_insert on public.editions for insert to authenticated with check(not is_public and review_status='ai-assisted-draft' and exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy editions_staff_update on public.editions for update to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid()))) with check(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())));
create policy chapters_staff_insert on public.chapters for insert to authenticated with check(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())) and exists(select 1 from public.editions e where e.id=edition_id and not e.is_public and e.review_status='ai-assisted-draft'));
create policy chapters_staff_update on public.chapters for update to authenticated using(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())) and exists(select 1 from public.editions e where e.id=edition_id and not e.is_public and e.review_status='ai-assisted-draft')) with check(exists(select 1 from public.editorial_members m where m.user_id=(select auth.uid())) and exists(select 1 from public.editions e where e.id=edition_id and not e.is_public and e.review_status='ai-assisted-draft'));
-- Transition checks apply even if a client bypasses the UI.
create function editorial_private.guard_edition() returns trigger language plpgsql security invoker set search_path='' as $$
declare staff_role text;
begin
 if current_user not in ('authenticated','anon') then return new; end if;
 select role into staff_role from public.editorial_members where user_id=auth.uid();
 if staff_role is null then raise exception 'Editorial membership required'; end if;
 if old.is_public and not new.is_public and staff_role='publisher' and new.review_status=old.review_status and new.license_note=old.license_note then
  new.updated_at=now(); return new;
 end if;
 if not old.is_public and old.review_status='ai-assisted-draft' and not new.is_public and new.review_status in ('ai-assisted-draft','in-review') then
  if new.review_status='in-review' and (length(trim(new.license_note))<20 or lower(new.license_note) like '%pending%' or not exists(select 1 from public.chapters c where c.edition_id=old.id)) then raise exception 'Add chapters and confirm licensing before submitting'; end if;
  new.updated_at=now(); return new;
 end if;
 if staff_role='publisher' and not old.is_public and old.review_status='in-review' and new.review_status='ai-assisted-draft' and not new.is_public and new.license_note=old.license_note then
  new.updated_at=now(); return new;
 end if;
 if staff_role='publisher' and not old.is_public and old.review_status='in-review' and new.review_status='reviewed' and new.is_public and new.license_note=old.license_note
 and exists(select 1 from public.editorial_reviews r where r.edition_id=old.id and r.reviewer_id=auth.uid() and r.created_at>=old.updated_at) then
  new.updated_at=now(); return new;
 end if;
 if staff_role='publisher' and not old.is_public and old.review_status='reviewed' and new.review_status='reviewed' and new.is_public and new.license_note=old.license_note then
  new.updated_at=now(); return new;
 end if;
 raise exception 'Editorial transition not permitted';
end $$;
revoke all on function editorial_private.guard_edition() from public,anon,authenticated;
create trigger guard_edition_transition before update on public.editions for each row execute function editorial_private.guard_edition();
-- Serialize chapter changes against submission/review, including concurrent requests.
create function editorial_private.guard_chapter() returns trigger language plpgsql security definer set search_path='' as $$
declare target public.editions%rowtype;
begin
 if auth.uid() is not null then
  if not exists(select 1 from public.editorial_members m where m.user_id=auth.uid()) then raise exception 'Editorial membership required'; end if;
  select * into target from public.editions where id=new.edition_id for update;
  if not found or target.is_public or target.review_status<>'ai-assisted-draft' then raise exception 'Only private drafts may be edited'; end if;
 end if;
 return new;
end $$;
revoke all on function editorial_private.guard_chapter() from public,anon,authenticated;
create trigger guard_chapter_change before insert or update on public.chapters for each row execute function editorial_private.guard_chapter();
create function editorial_private.record_revision() returns trigger language plpgsql security definer set search_path='' as $$
begin
 insert into public.chapter_revisions(chapter_id,edition_id,title,body,position,changed_by)
 values(new.id,new.edition_id,new.title,new.body,new.position,auth.uid());
 return new;
end $$;
revoke all on function editorial_private.record_revision() from public,anon,authenticated;
create trigger record_chapter_revision after insert or update on public.chapters for each row execute function editorial_private.record_revision();
insert into public.chapter_revisions(chapter_id,edition_id,title,body,position)
select id,edition_id,title,body,position from public.chapters;
commit;