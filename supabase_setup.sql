-- ===================================================
-- SQL Setup untuk Database LKPD Array C++
-- File ini berisi query SQL untuk membuat tabel dan policy
-- ===================================================

-- 1. BUAT TABEL lkpd_submissions
CREATE TABLE IF NOT EXISTS public.lkpd_submissions (
    id BIGSERIAL PRIMARY KEY,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    student_name TEXT NOT NULL,
    student_class TEXT NOT NULL,
    answers JSONB NOT NULL,
    submitted_at TIMESTAMPTZ NOT NULL,
    progress INTEGER DEFAULT 0
);

-- 2. ENABLE ROW LEVEL SECURITY
ALTER TABLE public.lkpd_submissions ENABLE ROW LEVEL SECURITY;

-- 3. BUAT POLICY untuk INSERT (allow semua user insert data)
CREATE POLICY "Enable insert for all users"
ON public.lkpd_submissions
FOR INSERT
TO public
WITH CHECK (true);

-- 4. BUAT POLICY untuk SELECT (allow semua user baca data)
CREATE POLICY "Enable select for all users"
ON public.lkpd_submissions
FOR SELECT
TO public
USING (true);

-- 5. (OPSIONAL) BUAT INDEX untuk performa query
CREATE INDEX IF NOT EXISTS idx_lkpd_student_name ON public.lkpd_submissions(student_name);
CREATE INDEX IF NOT EXISTS idx_lkpd_student_class ON public.lkpd_submissions(student_class);
CREATE INDEX IF NOT EXISTS idx_lkpd_created_at ON public.lkpd_submissions(created_at DESC);

-- ===================================================
-- QUERY UNTUK MELIHAT DATA
-- ===================================================

-- Lihat semua submissions
-- SELECT * FROM lkpd_submissions ORDER BY created_at DESC;

-- Lihat submissions hari ini
-- SELECT * FROM lkpd_submissions
-- WHERE DATE(created_at) = CURRENT_DATE
-- ORDER BY created_at DESC;

-- Hitung total submissions per kelas
-- SELECT student_class, COUNT(*) as total_siswa
-- FROM lkpd_submissions
-- GROUP BY student_class
-- ORDER BY total_siswa DESC;

-- Lihat rata-rata progress per kelas
-- SELECT student_class,
--        AVG(progress) as avg_progress,
--        COUNT(*) as total_siswa
-- FROM lkpd_submissions
-- GROUP BY student_class
-- ORDER BY avg_progress DESC;

-- Cari submission berdasarkan nama
-- SELECT * FROM lkpd_submissions
-- WHERE student_name ILIKE '%nama%'
-- ORDER BY created_at DESC;

-- Export jawaban untuk soal tertentu
-- SELECT student_name, student_class,
--        jsonb_array_elements(answers)->>'question_number' as soal_no,
--        jsonb_array_elements(answers)->>'answer' as jawaban
-- FROM lkpd_submissions
-- WHERE jsonb_array_elements(answers)->>'question_number' = '1';

-- ===================================================
-- QUERY UNTUK MAINTENANCE
-- ===================================================

-- Hapus submissions lebih dari 6 bulan
-- DELETE FROM lkpd_submissions
-- WHERE created_at < NOW() - INTERVAL '6 months';

-- Hapus semua data (HATI-HATI!)
-- TRUNCATE TABLE lkpd_submissions RESTART IDENTITY;

-- ===================================================
-- INFORMASI TABEL
-- ===================================================

-- Cek struktur tabel
-- SELECT column_name, data_type, is_nullable, column_default
-- FROM information_schema.columns
-- WHERE table_name = 'lkpd_submissions'
-- ORDER BY ordinal_position;

-- Cek total data
-- SELECT COUNT(*) as total_submissions FROM lkpd_submissions;

-- Cek ukuran tabel
-- SELECT pg_size_pretty(pg_total_relation_size('lkpd_submissions')) as table_size;
