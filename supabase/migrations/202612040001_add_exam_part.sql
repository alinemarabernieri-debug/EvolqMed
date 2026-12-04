-- EvolqMed: adiciona classificação livre da parte da prova.
-- Alteração aditiva: não remove nem modifica registros existentes.
ALTER TABLE public.questions
ADD COLUMN IF NOT EXISTS exam_part TEXT;
