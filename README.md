# Simulasi CAT BKN

Website latihan mandiri SKD CPNS (TWK 30, TIU 35, TKP 45 soal, 100 menit), meniru alur halaman simulasi ujian peserta CAT BKN. Bukan situs resmi BKN; soal contoh umum untuk latihan.

Di layar masuk, nomor peserta wajib 1 sampai 10 dan peserta memilih formasi jabatan (20 formasi dari tabel `bank_skb`). Setelah bagian SKD 110 soal selesai, ujian lanjut ke bagian SKB sesuai formasi terpilih; skor SKD dan SKB ditampilkan terpisah.

## Database soal Supabase

1. Buat project di Supabase, buka SQL Editor, jalankan seluruh isi `supabase.sql` (membuat tabel `soal`, policy baca publik untuk anon, dan mengisi 110 soal).
2. Di `index.html`, isi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` dari Project Settings > API (anon public key saja, jangan secret/service key).
3. Website memuat soal dari tabel `soal`; bila Supabase belum diisi atau gagal diakses, website memakai soal cadangan lokal.
