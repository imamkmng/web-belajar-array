# Panduan Setup Supabase untuk LKPD Array C++

## 📋 Langkah-langkah Setup

### 1. Buat Akun Supabase
1. Kunjungi [https://supabase.com](https://supabase.com)
2. Klik "Start your project" atau "Sign Up"
3. Daftar menggunakan GitHub atau email

### 2. Buat Project Baru
1. Setelah login, klik "New Project"
2. Isi detail project:
   - **Name**: `lkpd-array-cpp` (atau nama bebas)
   - **Database Password**: Buat password yang kuat (SIMPAN password ini!)
   - **Region**: Pilih yang terdekat (contoh: Southeast Asia - Singapore)
3. Klik "Create new project"
4. Tunggu beberapa menit hingga project selesai dibuat

### 3. Buat Tabel Database
1. Setelah project siap, klik menu **"Table Editor"** di sidebar kiri
2. Klik tombol **"Create a new table"**
3. Isi konfigurasi tabel:
   - **Name**: `lkpd_submissions`
   - **Description**: Tabel untuk menyimpan jawaban LKPD siswa
   - **Enable Row Level Security (RLS)**: ✅ AKTIFKAN

4. Tambahkan kolom-kolom berikut (klik "+ Add column"):

   | Column Name | Type | Default Value | Primary | Nullable | Unique |
   |------------|------|---------------|---------|----------|--------|
   | id | int8 | (auto-increment) | ✅ | ❌ | ✅ |
   | created_at | timestamptz | now() | ❌ | ❌ | ❌ |
   | student_name | text | - | ❌ | ❌ | ❌ |
   | student_class | text | - | ❌ | ❌ | ❌ |
   | answers | jsonb | - | ❌ | ❌ | ❌ |
   | submitted_at | timestamptz | - | ❌ | ❌ | ❌ |
   | progress | int4 | 0 | ❌ | ✅ | ❌ |

5. Klik **"Save"** untuk membuat tabel

### 4. Konfigurasi Row Level Security (RLS)

Karena RLS diaktifkan, kita perlu membuat policy agar aplikasi bisa insert data:

1. Klik tabel **"lkpd_submissions"** yang baru dibuat
2. Klik tab **"Policies"**
3. Klik **"Create policy"**
4. Pilih **"Create policy from scratch"**
5. Isi policy:
   - **Policy name**: `Enable insert for all users`
   - **Allowed operation**: SELECT `INSERT` saja
   - **Target roles**: `public`
   - **Policy definition**:
     ```sql
     true
     ```
6. Klik **"Save policy"**

7. Buat policy lagi untuk SELECT (agar bisa membaca data):
   - **Policy name**: `Enable select for all users`
   - **Allowed operation**: SELECT `SELECT` saja
   - **Target roles**: `public`
   - **Policy definition**:
     ```sql
     true
     ```
8. Klik **"Save policy"**

### 5. Ambil Kredensial API

1. Klik menu **"Settings"** (ikon gear) di sidebar kiri
2. Klik **"API"** di submenu
3. Anda akan melihat:
   - **Project URL**: `https://xxxxxxxxxxxxx.supabase.co`
   - **Project API keys**:
     - `anon/public key`: Key yang akan digunakan (dimulai dengan `eyJ...`)

### 6. Konfigurasi File HTML

1. Buka file `index.html`
2. Cari baris berikut (sekitar baris 745-746):

```javascript
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

3. Ganti dengan kredensial Anda:

```javascript
const SUPABASE_URL = 'https://xxxxxxxxxxxxx.supabase.co'; // Paste Project URL
const SUPABASE_ANON_KEY = 'eyJhbGc...'; // Paste anon/public key
```

### 7. Testing

1. Buka file `index.html` di browser
2. Klik tab **"LKPD"**
3. Isi:
   - Nama Lengkap
   - Kelas
   - Minimal satu jawaban
4. Klik tombol **"💾 Simpan Jawaban ke Database"**
5. Jika berhasil, akan muncul pesan: **"✅ Jawaban berhasil disimpan!"**

### 8. Cek Data di Supabase

1. Kembali ke Supabase Dashboard
2. Klik menu **"Table Editor"**
3. Pilih tabel **"lkpd_submissions"**
4. Anda akan melihat data yang baru saja disubmit!

## 📊 Struktur Data yang Disimpan

Data yang disimpan dalam tabel memiliki format:

```json
{
  "id": 1,
  "created_at": "2025-01-19T10:30:00.000Z",
  "student_name": "Budi Santoso",
  "student_class": "X RPL 1",
  "submitted_at": "2025-01-19T10:30:00.000Z",
  "progress": 100,
  "answers": [
    {
      "question_number": 1,
      "answer": "Array adalah struktur data..."
    },
    {
      "question_number": 2,
      "answer": "Indeks dimulai dari 0 karena..."
    },
    // ... dst
  ]
}
```

## 🔒 Keamanan

**PENTING**:
- Jangan pernah share **Service Role Key** (yang secret)
- Hanya gunakan **anon/public key** di HTML
- RLS (Row Level Security) sudah melindungi data
- Untuk production, sebaiknya tambahkan validasi server-side

## 📖 Melihat Data Submissions

### Cara 1: Via Table Editor (GUI)
1. Buka Supabase Dashboard
2. Table Editor → lkpd_submissions
3. Lihat semua data submissions

### Cara 2: Via SQL Query
1. Klik menu **"SQL Editor"**
2. Jalankan query:

```sql
-- Lihat semua submissions
SELECT * FROM lkpd_submissions
ORDER BY created_at DESC;

-- Lihat submissions per kelas
SELECT student_class, COUNT(*) as total_siswa
FROM lkpd_submissions
GROUP BY student_class;

-- Lihat rata-rata progress
SELECT AVG(progress) as rata_rata_progress
FROM lkpd_submissions;
```

## 🎯 Fitur Tambahan (Opsional)

### Export Data ke Excel/CSV
1. Di Table Editor, pilih tabel `lkpd_submissions`
2. Klik tombol menu (3 titik) di kanan atas
3. Pilih **"Export to CSV"**

### Melihat Data Real-time
Supabase mendukung real-time subscriptions. Jika ingin notifikasi saat ada submission baru, bisa tambahkan:

```javascript
// Contoh real-time subscription
const channel = supabase
  .channel('lkpd-changes')
  .on('postgres_changes',
    { event: 'INSERT', schema: 'public', table: 'lkpd_submissions' },
    (payload) => {
      console.log('Ada submission baru:', payload);
    }
  )
  .subscribe();
```

## ❓ Troubleshooting

### Error: "Failed to fetch"
- Pastikan Project URL dan API Key sudah benar
- Cek koneksi internet

### Error: "new row violates row-level security policy"
- Pastikan RLS policy sudah dibuat dengan benar
- Policy harus allow INSERT untuk public

### Data tidak muncul di tabel
- Refresh halaman Table Editor
- Cek di browser console (F12) apakah ada error

## 📞 Support

Jika ada masalah:
1. Cek dokumentasi Supabase: [https://supabase.com/docs](https://supabase.com/docs)
2. Lihat browser console (F12) untuk error details
3. Hubungi pembuat: Imam Rohman, S.Kom.

---

**Selamat mencoba! 🚀**
