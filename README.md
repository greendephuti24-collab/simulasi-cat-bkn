# Simulasi CAT BKN

Website latihan mandiri SKD CPNS (TWK 30, TIU 35, TKP 45 soal, 100 menit), meniru alur halaman simulasi ujian peserta CAT BKN. Bukan situs resmi BKN; soal contoh umum untuk latihan.

Di layar masuk, nomor peserta wajib 1 sampai 10 dan peserta memilih instansi lalu formasi jabatan secara terpisah; formasi menyesuaikan instansi terpilih. Kementerian Kehutanan memuat 32 jabatan CPNS TA 2026 sesuai SSCASN BKN/pengumuman PG.2/MENHUT-SETJEN/ROSDM/PEG.02/11/2026, masing-masing 3 soal SKB latihan. BPKP memuat formasi CPNS TA 2026 lengkap (Auditor Ahli Pertama 4 rumpun, Arsiparis, Pranata Humas, Analis Anggaran, Statistisi, Analis Hukum, Penelaah Teknis Kebijakan, Pengolah Data dan Informasi, Penata Keprotokolan, Konselor SDM), soal SKB disesuaikan jabatan terpilih. Setelah bagian SKD 110 soal selesai, ujian lanjut ke bagian SKB sesuai formasi terpilih; skor SKD dan SKB ditampilkan terpisah.

## Database soal Supabase

1. Buat project di Supabase, buka SQL Editor, jalankan seluruh isi `supabase.sql` (membuat tabel `soal`, policy baca publik untuk anon, dan mengisi 110 soal).
2. Di `index.html`, isi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` dari Project Settings > API (anon public key saja, jangan secret/service key).
3. Website memuat soal dari tabel `soal`; bila Supabase belum diisi atau gagal diakses, website memakai soal cadangan lokal.

## Peserta terdaftar dan hasil tes

Nomor peserta 1 sampai 10 didaftarkan ke tabel `peserta_hasil` di Supabase saat mulai ujian. Nomor yang sudah berstatus `selesai` tidak bisa dipakai peserta lain (login ditolak dan infografis hasil pendaftar itu ditampilkan). Hasil tes (skor TWK/TIU/TKP, total SKD, SKB, lulus/tidak ambang batas) tersimpan per pendaftar dan bisa dilihat dari daftar "Hasil peserta terdaftar" di halaman masuk, lengkap infografis grafik skor dengan garis ambang batas.

Agar aktif, jalankan isi `peserta-hasil.sql` sekali di Supabase Dashboard > SQL Editor (atau bagian akhir `supabase.sql`). Sebelum tabel itu dibuat, website memakai penyimpanan perangkat (localStorage) sebagai cadangan.
