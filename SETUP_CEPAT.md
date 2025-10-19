# 🚀 Setup Cepat Database Supabase

Kredensial Anda sudah dikonfigurasi! Sekarang tinggal buat tabel database.

## ✅ Kredensial (Sudah Terpasang)
- **URL**: https://fnapxksinrldepipydad.supabase.co
- **API Key**: Sudah dikonfigurasi di `index.html` dan `dashboard.html`

---

## 📋 Langkah Setup Database (5 Menit)

### 1. Login ke Supabase
1. Buka [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Login dengan akun Anda
3. Pilih project Anda

### 2. Buat Tabel via SQL Editor

1. Klik menu **"SQL Editor"** di sidebar kiri
2. Klik tombol **"New query"**
3. Copy **SEMUA** kode di bawah ini:

```sql
-- Buat tabel lkpd_submissions
CREATE TABLE IF NOT EXISTS public.lkpd_submissions (
    id BIGSERIAL PRIMARY KEY,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    student_name TEXT NOT NULL,
    student_class TEXT NOT NULL,
    answers JSONB NOT NULL,
    submitted_at TIMESTAMPTZ NOT NULL,
    progress INTEGER DEFAULT 0
);

-- Enable Row Level Security
ALTER TABLE public.lkpd_submissions ENABLE ROW LEVEL SECURITY;

-- Policy: Allow INSERT untuk semua user
CREATE POLICY "Enable insert for all users"
ON public.lkpd_submissions
FOR INSERT
TO public
WITH CHECK (true);

-- Policy: Allow SELECT untuk semua user
CREATE POLICY "Enable select for all users"
ON public.lkpd_submissions
FOR SELECT
TO public
USING (true);

-- Index untuk performa
CREATE INDEX IF NOT EXISTS idx_lkpd_student_name ON public.lkpd_submissions(student_name);
CREATE INDEX IF NOT EXISTS idx_lkpd_student_class ON public.lkpd_submissions(student_class);
CREATE INDEX IF NOT EXISTS idx_lkpd_created_at ON public.lkpd_submissions(created_at DESC);
```

4. Klik tombol **"Run"** atau tekan `Ctrl+Enter`
5. Tunggu hingga muncul pesan **"Success. No rows returned"**

### 3. Verifikasi Tabel Sudah Dibuat

1. Klik menu **"Table Editor"** di sidebar kiri
2. Anda akan melihat tabel **"lkpd_submissions"**
3. Klik tabel tersebut, seharusnya kosong (belum ada data)

---

## ✅ SELESAI! Sekarang Bisa Digunakan

### Testing untuk Siswa:
1. Buka file **`index.html`** di browser
2. Klik tab **"LKPD"**
3. Isi nama dan kelas
4. Jawab minimal 1 pertanyaan
5. Klik **"💾 Simpan Jawaban ke Database"**
6. Seharusnya muncul pesan: **"✅ Jawaban berhasil disimpan!"**

### Melihat Hasil untuk Guru:
1. Buka file **`dashboard.html`** di browser
2. Anda akan melihat data siswa yang sudah submit
3. Klik **"👁️ Lihat"** untuk detail jawaban

---

## 🔍 Cek Data di Supabase

1. Kembali ke Supabase Dashboard
2. **Table Editor** → **lkpd_submissions**
3. Anda akan melihat data yang baru saja di-submit!

---

## ❌ Troubleshooting

### Error: "relation public.lkpd_submissions does not exist"
**Solusi**: SQL belum dijalankan. Ulangi langkah 2.

### Error: "new row violates row-level security policy"
**Solusi**: Policy belum dibuat. Jalankan ulang semua SQL di langkah 2.

### Data tidak muncul di dashboard
**Solusi**:
1. Refresh halaman dashboard (F5)
2. Cek browser console (F12) untuk error
3. Pastikan sudah ada data di Table Editor

### Submit gagal dengan error "Failed to fetch"
**Solusi**:
1. Cek koneksi internet
2. Pastikan kredensial benar (sudah dikonfigurasi otomatis)
3. Cek browser console (F12) untuk detail error

---

## 📊 Query Berguna (Opsional)

### Lihat semua submissions:
```sql
SELECT * FROM lkpd_submissions ORDER BY created_at DESC;
```

### Hitung total siswa per kelas:
```sql
SELECT student_class, COUNT(*) as total
FROM lkpd_submissions
GROUP BY student_class;
```

### Hapus semua data (reset):
```sql
TRUNCATE TABLE lkpd_submissions RESTART IDENTITY;
```

---

**Selamat! Setup selesai! 🎉**

Jika ada masalah, lihat file **SETUP_SUPABASE.md** untuk panduan lengkap.
