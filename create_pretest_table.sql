-- ============================================
-- SQL Script untuk Membuat Tabel Pre-Test
-- Database: Supabase PostgreSQL
-- ============================================

-- 1. Buat tabel pretest_results
CREATE TABLE IF NOT EXISTS public.pretest_results (
    id BIGSERIAL PRIMARY KEY,
    student_name TEXT NOT NULL,
    student_class TEXT NOT NULL,
    answers JSONB,
    score INTEGER NOT NULL CHECK (score >= 0 AND score <= 100),
    submitted_at TIMESTAMPTZ DEFAULT NOW(),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Tambahkan komentar untuk dokumentasi
COMMENT ON TABLE public.pretest_results IS 'Tabel untuk menyimpan hasil pre-test siswa materi Array C++';
COMMENT ON COLUMN public.pretest_results.id IS 'Primary key auto-increment';
COMMENT ON COLUMN public.pretest_results.student_name IS 'Nama lengkap siswa';
COMMENT ON COLUMN public.pretest_results.student_class IS 'Kelas siswa (contoh: XII RPL 1)';
COMMENT ON COLUMN public.pretest_results.answers IS 'Jawaban siswa dalam format JSON {q1: "A", q2: "B", ...}';
COMMENT ON COLUMN public.pretest_results.score IS 'Nilai pre-test (0-100)';
COMMENT ON COLUMN public.pretest_results.submitted_at IS 'Waktu submit pre-test';
COMMENT ON COLUMN public.pretest_results.created_at IS 'Waktu record dibuat';

-- 3. Buat index untuk performa query yang lebih baik
CREATE INDEX IF NOT EXISTS idx_pretest_score
ON public.pretest_results(score DESC);

CREATE INDEX IF NOT EXISTS idx_pretest_class
ON public.pretest_results(student_class);

CREATE INDEX IF NOT EXISTS idx_pretest_submitted
ON public.pretest_results(submitted_at DESC);

-- 4. Nonaktifkan RLS (Row Level Security) untuk kemudahan akses
-- Catatan: Untuk production, sebaiknya aktifkan RLS dengan policy yang sesuai
ALTER TABLE public.pretest_results DISABLE ROW LEVEL SECURITY;

-- ============================================
-- ALTERNATIF: Jika ingin menggunakan RLS
-- ============================================
-- Uncomment baris-baris berikut jika ingin mengaktifkan RLS:

-- ALTER TABLE public.pretest_results ENABLE ROW LEVEL SECURITY;

-- -- Policy: Semua orang bisa insert (untuk siswa submit pre-test)
-- CREATE POLICY "Enable insert for all users"
-- ON public.pretest_results
-- FOR INSERT
-- TO anon, authenticated
-- WITH CHECK (true);

-- -- Policy: Semua orang bisa read (untuk dashboard guru)
-- CREATE POLICY "Enable read for all users"
-- ON public.pretest_results
-- FOR SELECT
-- TO anon, authenticated
-- USING (true);

-- -- Policy: Hanya authenticated user yang bisa update (opsional)
-- CREATE POLICY "Enable update for authenticated users only"
-- ON public.pretest_results
-- FOR UPDATE
-- TO authenticated
-- USING (true)
-- WITH CHECK (true);

-- -- Policy: Hanya authenticated user yang bisa delete (opsional)
-- CREATE POLICY "Enable delete for authenticated users only"
-- ON public.pretest_results
-- FOR DELETE
-- TO authenticated
-- USING (true);

-- ============================================
-- Verifikasi & Testing
-- ============================================

-- Cek apakah tabel sudah dibuat
SELECT table_name, table_type
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_name = 'pretest_results';

-- Cek struktur kolom
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name = 'pretest_results'
ORDER BY ordinal_position;

-- Cek index yang sudah dibuat
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'pretest_results';

-- Test insert data dummy (opsional)
-- INSERT INTO public.pretest_results (student_name, student_class, answers, score)
-- VALUES
--     ('Ahmad Fauzi', 'XII RPL 1', '{"q1":"C","q2":"B","q3":"C","q4":"D","q5":"B"}'::jsonb, 100),
--     ('Siti Nurhaliza', 'XII RPL 1', '{"q1":"C","q2":"B","q3":"C","q4":"D","q5":"A"}'::jsonb, 80),
--     ('Budi Santoso', 'XII RPL 2', '{"q1":"A","q2":"B","q3":"C","q4":"D","q5":"B"}'::jsonb, 60);

-- Lihat semua data
-- SELECT * FROM public.pretest_results ORDER BY score DESC;

-- ============================================
-- SELESAI
-- ============================================
-- Cara menggunakan:
-- 1. Login ke Supabase Dashboard (https://supabase.com/dashboard)
-- 2. Pilih project Anda
-- 3. Klik "SQL Editor" di menu kiri
-- 4. Klik "New Query"
-- 5. Copy-paste isi file ini
-- 6. Klik "Run" atau tekan Ctrl+Enter
-- 7. Selesai! Tabel sudah siap digunakan
-- ============================================
