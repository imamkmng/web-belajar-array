# 📚 Sistem Pembelajaran Array C++ dengan Pre-Test & Generator Kelompok

Aplikasi web interaktif untuk pembelajaran Array C++ (1 Dimensi & 2 Dimensi) dengan fitur Pre-Test, LKPD, dan Generator Kelompok Heterogen berbasis Supabase.

## 📁 File-file dalam Project

### 1. **index.html**
Halaman utama pembelajaran untuk siswa, berisi:
- Materi Array 1 Dimensi & Array 2 Dimensi
- Visualisasi interaktif array & matriks
- Navigasi ke Pre-Test
- LKPD (Lembar Kerja Peserta Didik) interaktif
- Form input nama dan kelas
- Tombol submit untuk menyimpan jawaban ke Supabase

### 2. **pretest.html** ⭐ NEW
Halaman pre-test untuk siswa, berisi:
- 5 soal pilihan ganda materi Array & Array 2D
- Sistem penilaian otomatis
- Progress tracker
- Validasi input & jawaban
- Penyimpanan hasil ke database Supabase
- Modal hasil dengan skor final

### 3. **dashboard.html** ⭐ UPDATED
Halaman dashboard untuk guru, berisi 3 tab:
- **Tab 1: LKPD Submissions** - Lihat hasil pengerjaan LKPD siswa
- **Tab 2: Pre-Test Results** - Lihat ranking hasil pre-test
- **Tab 3: Generator Kelompok** - Buat kelompok heterogen otomatis
- Statistik lengkap (total submissions, rata-rata, dll)
- Filter & search data
- Export data ke CSV

### 4. **create_pretest_table.sql** ⭐ NEW
File SQL untuk membuat tabel pre-test:
- Query membuat tabel `pretest_results`
- Index untuk performa optimal
- Policy untuk Row Level Security (optional)
- Query verifikasi & testing

---

## 🚀 Cara Menggunakan

### A. Setup Awal (Untuk Guru/Admin)

#### 1. Setup Supabase Database

1. Buat akun di [Supabase](https://supabase.com)
2. Buat project baru
3. Buka **SQL Editor** di Supabase Dashboard
4. **Untuk tabel LKPD**: Lihat file `supabase_setup.sql` (jika ada)
5. **Untuk tabel Pre-Test**: Copy semua isi file `create_pretest_table.sql`
6. Paste dan jalankan (klik Run atau Ctrl+Enter)
7. Ambil kredensial API:
   - Settings → API → **Project URL**
   - Settings → API → **anon/public key**

#### 2. Konfigurasi File HTML

Update kredensial Supabase di **3 file**:

**Di `index.html`** (baris 745-746):
```javascript
const SUPABASE_URL = 'https://xxxxxxxxxxxxx.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGc...';
```

**Di `pretest.html`** (baris 420-421):
```javascript
const SUPABASE_URL = 'https://xxxxxxxxxxxxx.supabase.co'; // SAMA
const SUPABASE_ANON_KEY = 'eyJhbGc...'; // SAMA
```

**Di `dashboard.html`** (baris 476-477):
```javascript
const SUPABASE_URL = 'https://xxxxxxxxxxxxx.supabase.co'; // SAMA
const SUPABASE_ANON_KEY = 'eyJhbGc...'; // SAMA
```

### B. Untuk Siswa

#### 📖 Belajar Materi
1. Buka file **index.html** di browser
2. Pelajari materi Array 1D pada tab pertama
3. Pelajari materi Array 2D pada tab kedua
4. Lihat visualisasi interaktif

#### 📝 Mengerjakan Pre-Test
1. Klik tab **"📝 Pre-Test"** di index.html
2. Atau langsung buka **pretest.html**
3. Isi **Nama Lengkap** dan **Kelas**
4. Jawab 5 soal pilihan ganda
5. Klik **"📤 Submit Pre-Test"**
6. Lihat nilai Anda di modal hasil

#### ✏️ Mengerjakan LKPD
1. Klik tab **"LKPD"** di index.html
2. Isi **Nama Lengkap** dan **Kelas**
3. Jawab semua pertanyaan yang tersedia
4. Centang checklist sesuai bagian yang sudah dikerjakan
5. Klik tombol **"💾 Simpan Jawaban"**
6. Tunggu konfirmasi berhasil

### C. Untuk Guru

#### 📊 Melihat Hasil LKPD
1. Buka file **dashboard.html** di browser
2. Pastikan tab **"📝 LKPD Submissions"** aktif
3. Lihat statistik di bagian atas
4. Gunakan filter untuk mencari siswa/kelas tertentu
5. Klik **"👁️ Lihat"** untuk detail jawaban siswa
6. Klik **"📥 Export CSV"** untuk download data

#### 📈 Melihat Hasil Pre-Test
1. Klik tab **"📊 Pre-Test Results"**
2. Lihat ranking siswa berdasarkan nilai
3. Analisis hasil per kelas
4. Export jika diperlukan

#### 👥 Generate Kelompok Heterogen
1. Klik tab **"👥 Generator Kelompok"**
2. Atur **jumlah anggota per kelompok** (2-10 orang)
3. Klik **"🎲 Generate Kelompok"**
4. Lihat hasil kelompok dengan statistik:
   - Jumlah anggota
   - Rata-rata nilai kelompok
   - Range nilai (min-max)
5. Klik **"📥 Export Kelompok"** untuk download CSV

---

## 📊 Struktur Database

### Tabel 1: `lkpd_submissions`

| Kolom | Tipe | Deskripsi |
|-------|------|-----------|
| id | BIGSERIAL | ID unik (auto-increment) |
| created_at | TIMESTAMPTZ | Waktu record dibuat |
| student_name | TEXT | Nama lengkap siswa |
| student_class | TEXT | Kelas siswa |
| answers | JSONB | Array jawaban (JSON format) |
| submitted_at | TIMESTAMPTZ | Waktu siswa submit |
| progress | INTEGER | Progress pengerjaan (0-100%) |

### Tabel 2: `pretest_results` ⭐ NEW

| Kolom | Tipe | Deskripsi |
|-------|------|-----------|
| id | BIGSERIAL | ID unik (auto-increment) |
| student_name | TEXT | Nama lengkap siswa |
| student_class | TEXT | Kelas siswa |
| answers | JSONB | Jawaban siswa {q1:"A", q2:"B", ...} |
| score | INTEGER | Nilai pre-test (0-100) |
| submitted_at | TIMESTAMPTZ | Waktu submit |
| created_at | TIMESTAMPTZ | Waktu record dibuat |

### Contoh Data JSON `answers` (LKPD):
```json
[
  {
    "question_number": 1,
    "answer": "Array adalah struktur data yang menyimpan..."
  },
  {
    "question_number": 2,
    "answer": "Indeks array dimulai dari 0 karena..."
  }
]
```

### Contoh Data JSON `answers` (Pre-Test):
```json
{
  "q1": "C",
  "q2": "B",
  "q3": "C",
  "q4": "D",
  "q5": "B"
}
```

---

## 🎯 Kunci Jawaban Pre-Test

| Soal | Jawaban | Penjelasan |
|------|---------|------------|
| 1 | **C** | `nilai[2]` mengakses index ke-2 yang berisi nilai 30 |
| 2 | **B** | Format array 2D: `int matrix[baris][kolom]` = `int matrix[3][4]` |
| 3 | **B** | Array seperti rak buku dengan banyak kotak bernomor untuk menyimpan mainan |
| 4 | **D** | `matrix[1][2]` = baris index-1, kolom index-2 = **6** |
| 5 | **B** | Array buah = ["Apel", "Jeruk", "Mangga"] berisi **3 buah** |

**Penilaian:** Setiap soal bernilai 20 poin (Total = 100)

**Waktu:** 3 menit (Timer otomatis, auto-submit jika waktu habis)

---

## 🧮 Algoritma Generator Kelompok Heterogen

### Snake Draft Method

Algoritma yang memastikan setiap kelompok memiliki anggota dengan kemampuan beragam:

**Cara Kerja:**
1. Urutkan siswa berdasarkan nilai pre-test (tertinggi → terendah)
2. Hitung jumlah kelompok = Total siswa ÷ Anggota per kelompok
3. Distribusi dengan pola zig-zag:
   ```
   Kelompok: 1 → 2 → 3 → 4
             4 ← 3 ← 2 ← 1
             1 → 2 → 3 → 4
   ```

**Contoh:** 12 siswa, 4 orang per kelompok = 3 kelompok

```
Nilai siswa: 100, 90, 85, 80, 75, 70, 65, 60, 55, 50, 45, 40

Distribusi:
Kelompok 1: [100, 60, 55, 40] → Avg: 63.75 | Range: 40-100
Kelompok 2: [90, 65, 50]      → Avg: 68.33 | Range: 50-90
Kelompok 3: [85, 70, 45]      → Avg: 66.67 | Range: 45-85
```

**Hasil:** Setiap kelompok memiliki siswa pintar, sedang, dan kurang! ✅

---

## 🎯 Fitur-Fitur

### Untuk Siswa (index.html)
- ✅ Materi pembelajaran interaktif dengan visualisasi
- ✅ Contoh kode C++ dengan syntax highlighting
- ✅ LKPD dengan 5 soal (Pemahaman Konsep, Analisis Kode, Penerapan)
- ✅ Auto-save jawaban ke localStorage (tidak hilang saat refresh)
- ✅ Progress bar untuk tracking penyelesaian
- ✅ Validasi input sebelum submit
- ✅ Feedback real-time saat submit

### Untuk Guru (dashboard.html)
- ✅ Dashboard dengan statistik real-time
- ✅ Filter berdasarkan nama siswa
- ✅ Filter berdasarkan kelas
- ✅ View detail jawaban setiap siswa
- ✅ Export semua data ke CSV
- ✅ Progress bar untuk setiap siswa
- ✅ Responsive design

---

## 🔒 Keamanan

### Row Level Security (RLS)
Database sudah dilindungi dengan RLS:
- ✅ Siswa hanya bisa INSERT (submit jawaban)
- ✅ Semua user bisa SELECT (baca data)
- ✅ Tidak ada UPDATE atau DELETE dari client
- ✅ Menggunakan anon key (bukan service key)

### Best Practices
- ✅ Kredensial Supabase di-hardcode (untuk demo)
- ⚠️ Untuk production: pindahkan ke environment variables
- ⚠️ Jangan commit `.env` ke Git jika menggunakan env vars
- ⚠️ Jangan share Service Role Key (secret key)

---

## 📖 Query Berguna di Supabase

### Lihat semua submissions
```sql
SELECT * FROM lkpd_submissions
ORDER BY created_at DESC;
```

### Hitung submissions per kelas
```sql
SELECT student_class, COUNT(*) as total
FROM lkpd_submissions
GROUP BY student_class;
```

### Rata-rata progress per kelas
```sql
SELECT student_class, AVG(progress) as avg_progress
FROM lkpd_submissions
GROUP BY student_class
ORDER BY avg_progress DESC;
```

### Cari siswa tertentu
```sql
SELECT * FROM lkpd_submissions
WHERE student_name ILIKE '%nama%';
```

---

## 🛠️ Troubleshooting

### Error: "Failed to fetch"
- ✅ Cek koneksi internet
- ✅ Pastikan SUPABASE_URL dan SUPABASE_ANON_KEY sudah benar
- ✅ Cek browser console (F12) untuk detail error

### Error: "new row violates row-level security policy"
- ✅ Pastikan RLS policy sudah dibuat dengan benar
- ✅ Jalankan ulang `supabase_setup.sql`
- ✅ Cek di Supabase: Table Editor → lkpd_submissions → Policies

### Data tidak muncul di dashboard
- ✅ Refresh halaman dashboard
- ✅ Cek apakah kredensial dashboard sama dengan index.html
- ✅ Cek di Table Editor apakah data benar-benar tersimpan

### Jawaban tidak tersimpan
- ✅ Pastikan sudah isi nama dan kelas
- ✅ Pastikan minimal satu jawaban diisi
- ✅ Cek browser console untuk error message

---

## 🎨 Customization

### Mengganti Warna Theme
Edit CSS di `index.html` atau `dashboard.html`:
```css
/* Gradient background */
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);

/* Primary color */
background: linear-gradient(135deg, #3498db, #2980b9);
```

### Menambah Soal LKPD
Tambahkan di `index.html` dalam section LKPD:
```html
<div class="lkpd-question">
    <h4>Soal 6:</h4>
    <p>Pertanyaan baru...</p>
    <textarea class="lkpd-answer" placeholder="Tuliskan jawaban..." rows="3"></textarea>
</div>
```

### Mengubah Nama Tabel Database
1. Ganti di `supabase_setup.sql`: `CREATE TABLE nama_baru ...`
2. Ganti di `index.html` dan `dashboard.html`: `.from('nama_baru')`

---

## 📱 Responsive Design

Aplikasi sudah responsive dan bisa diakses di:
- ✅ Desktop (1200px+)
- ✅ Tablet (768px - 1199px)
- ✅ Mobile (< 768px)

---

## 🌐 Deployment

### Option 1: GitHub Pages
1. Upload semua file ke GitHub repository
2. Settings → Pages → Source: main branch
3. Akses via: `https://username.github.io/repo-name`

### Option 2: Netlify
1. Drag & drop folder ke [Netlify Drop](https://app.netlify.com/drop)
2. Atau connect GitHub repo
3. Deploy otomatis

### Option 3: Vercel
1. Import project dari GitHub
2. Deploy otomatis
3. Custom domain (gratis)

**Catatan**: Jangan lupa sudah konfigurasi kredensial Supabase sebelum deploy!

---

## 📞 Support & Kontribusi

### Dibuat oleh
**Imam Rohman, S.Kom.**

### Lisensi
Educational use - Free untuk digunakan di sekolah/pembelajaran

### Kontribusi
Pull requests welcome! Silakan fork dan submit PR untuk improvement.

---

## 📝 Changelog

### Version 2.0 (2025-01-19) ⭐ MAJOR UPDATE
- ✅ **Pre-Test System**: 5 soal pilihan ganda dengan auto-grading
- ✅ **Generator Kelompok Heterogen**: Snake draft algorithm
- ✅ **Dashboard 3 Tab**: LKPD, Pre-Test, Generator Kelompok
- ✅ **Export Kelompok**: Download hasil kelompok ke CSV
- ✅ **Navigasi Pre-Test**: Integrasi di index.html
- ✅ **Database Pre-Test**: Tabel `pretest_results` dengan SQL script
- ✅ **Ranking System**: Leaderboard hasil pre-test
- ✅ **Statistik Kelompok**: Avg score, range, jumlah anggota

### Version 1.0 (2025-01-19)
- ✅ Halaman pembelajaran Array 1D & 2D
- ✅ LKPD interaktif dengan 5 soal
- ✅ Integrasi Supabase database
- ✅ Dashboard untuk guru
- ✅ Export to CSV
- ✅ Auto-save localStorage
- ✅ Responsive design

---

## 🎓 Tujuan Pembelajaran

Setelah menggunakan aplikasi ini, siswa diharapkan mampu:
1. ✅ Menjelaskan cara array menyimpan nilai (indeks dan elemen)
2. ✅ Menjelaskan cara memberikan dan mengakses nilai array
3. ✅ Menjelaskan konsep array multidimensi
4. ✅ Menggunakan array untuk menyimpan dan memanipulasi data

---

**Selamat menggunakan! 🚀**
