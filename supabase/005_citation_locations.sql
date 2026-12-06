-- Conserva la página del PDF donde aparece cada fragmento citado por el RAG.
-- Ejecutar una vez después de 004_note_drafts.sql en Supabase SQL Editor.

alter table public.study_chunks
  add column if not exists page_number integer
  check (page_number is null or page_number > 0);
