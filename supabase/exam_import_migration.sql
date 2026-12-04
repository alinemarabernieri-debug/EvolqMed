-- EvolqMed: Central de Importação de Provas (PDF)
-- Execute este arquivo no Supabase SQL Editor uma única vez.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('exam-imports', 'exam-imports', false, 52428800, array['application/pdf'])
on conflict (id) do update set public = false, file_size_limit = 52428800,
  allowed_mime_types = array['application/pdf'];

create table if not exists public.exam_import_batches (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  preparation_area text not null,
  exam_year integer,
  board text,
  exam_name text,
  job_title text,
  exam_part text,
  original_filename text not null,
  original_file_path text not null,
  page_count integer,
  total_questions integer not null default 0,
  status text not null default 'pending' check (status in ('pending','reviewing','completed')),
  constraint exam_import_batches_year_check check (exam_year is null or exam_year between 1900 and 2100)
);

create table if not exists public.exam_import_questions (
  id uuid primary key default gen_random_uuid(),
  batch_id uuid not null references public.exam_import_batches(id) on delete cascade,
  sequence_no integer not null,
  source_page integer,
  statement text not null default '',
  alternatives jsonb not null default '{}'::jsonb,
  correct_answer text,
  subject text,
  topic text,
  explanation text,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  published_question_id uuid references public.questions(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique(batch_id, sequence_no),
  constraint exam_import_questions_key_check check (correct_answer is null or correct_answer in ('A','B','C','D','E'))
);

create index if not exists exam_import_batches_created_by_idx on public.exam_import_batches(created_by, created_at desc);
create index if not exists exam_import_questions_batch_idx on public.exam_import_questions(batch_id, sequence_no);

alter table public.exam_import_batches enable row level security;
alter table public.exam_import_questions enable row level security;

drop policy if exists "Admins manage exam import batches" on public.exam_import_batches;
create policy "Admins manage exam import batches" on public.exam_import_batches
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Admins manage exam import questions" on public.exam_import_questions;
create policy "Admins manage exam import questions" on public.exam_import_questions
  for all to authenticated using (public.is_admin()) with check (public.is_admin());

grant select, insert, update, delete on public.exam_import_batches to authenticated;
grant select, insert, update, delete on public.exam_import_questions to authenticated;

drop policy if exists "Admins read exam import PDFs" on storage.objects;
create policy "Admins read exam import PDFs" on storage.objects
  for select to authenticated using (bucket_id = 'exam-imports' and public.is_admin());

drop policy if exists "Admins upload exam import PDFs" on storage.objects;
create policy "Admins upload exam import PDFs" on storage.objects
  for insert to authenticated with check (bucket_id = 'exam-imports' and public.is_admin());

drop policy if exists "Admins delete exam import PDFs" on storage.objects;
create policy "Admins delete exam import PDFs" on storage.objects
  for delete to authenticated using (bucket_id = 'exam-imports' and public.is_admin());
