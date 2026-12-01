create index if not exists assessments_chapter_id_idx on public.assessments(chapter_id);
create index if not exists books_department_id_idx on public.books(department_id);
create index if not exists chapter_sources_source_id_idx on public.chapter_sources(source_id);
create index if not exists editorial_reviews_edition_id_idx on public.editorial_reviews(edition_id);
