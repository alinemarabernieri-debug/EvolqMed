-- EvolqMed: classificação do tipo de conhecimento por questão
-- Execute no SQL Editor do Supabase antes de aprovar questões com o novo campo.
alter table public.exam_import_questions
  add column if not exists knowledge_type text;

alter table public.questions
  add column if not exists knowledge_type text;

comment on column public.exam_import_questions.knowledge_type is
  'Classificação definida pelo administrador para cada questão importada, como Português, Matemática ou Conhecimentos Específicos.';

comment on column public.questions.knowledge_type is
  'Tipo de conhecimento da questão, definido pelo administrador durante a revisão da importação.';
