# Simulasi CAT BKN

Website latihan mandiri SKD CPNS (TWK 30, TIU 35, TKP 45 soal, 100 menit), meniru alur halaman simulasi ujian peserta CAT BKN. Bukan situs resmi BKN; soal contoh umum untuk latihan.

Di layar masuk, nomor peserta wajib 1 sampai 10 dan peserta memilih instansi lalu formasi jabatan secara terpisah; formasi menyesuaikan instansi terpilih. Kementerian Kehutanan memuat 32 jabatan CPNS TA 2026 sesuai SSCASN BKN/pengumuman PG.2/MENHUT-SETJEN/ROSDM/PEG.02/11/2026, masing-masing 10 soal SKB latihan, diacak 5 soal per ujian. BPKP memuat formasi CPNS TA 2026 lengkap (Auditor Ahli Pertama 4 rumpun, Arsiparis, Pranata Humas, Analis Anggaran, Statistisi, Analis Hukum, Penelaah Teknis Kebijakan, Pengolah Data dan Informasi, Penata Keprotokolan, Konselor SDM), soal SKB disesuaikan jabatan terpilih. Setelah bagian SKD 110 soal selesai, ujian lanjut ke bagian SKB sesuai formasi terpilih; skor SKD dan SKB ditampilkan terpisah.

## Database soal Supabase

1. Buat project di Supabase, buka SQL Editor, jalankan seluruh isi `supabase.sql` (membuat tabel `soal`, policy baca publik untuk anon, dan mengisi 110 soal).
2. Di `index.html`, isi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` dari Project Settings > API (anon public key saja, jangan secret/service key).
3. Website memuat soal dari tabel `soal`; bila Supabase belum diisi atau gagal diakses, website memakai soal cadangan lokal.

## Peserta terdaftar dan hasil tes

Nomor peserta 1 sampai 10 didaftarkan ke tabel `peserta_hasil` di Supabase saat mulai ujian. Nomor yang sudah berstatus `selesai` tidak bisa dipakai peserta lain dengan nama berbeda (login ditolak dan infografis hasil pendaftar itu ditampilkan), tetapi peserta dengan nama yang sama bisa memulai lagi tes dengan nomor yang sama. Memulai ulang setelah penilaian dihitung percobaan berikutnya untuk jabatan yang sama (sudah selesai 2 kali, mulai lagi adalah percobaan ke-3); label percobaan ke berapa tampil di halaman ujian, hasil, daftar peserta, dan workspace Pantau, lengkap grafik perkembangan per percobaan. Pendaftar yang sama digabung satu baris per nama+jabatan (jabatan berbeda baris terpisah); percobaan yang sempat tercatat di nomor lain digabung ke nomor terkecilnya oleh bagian konsolidasi di `peserta-hasil.sql` sehingga nomor lain kosong lagi (contoh Maya Nurlena terikat nomor 1, nomor 2-10 kosong). Bila peserta tidak menyelesaikan tes dalam satu waktu, progresnya (paket soal persis, jawaban, tanda ragu, posisi soal, fase SKD/SKB, sisa waktu) tersimpan di kolom `progres` tabel `peserta_hasil` dan localStorage; login kembali dengan nama dan nomor yang sama melanjutkan tes dari posisi terakhir, bukan dari awal dan bukan percobaan baru. Hasil tes (skor TWK/TIU/TKP, total SKD, SKB, lulus/tidak ambang batas) tersimpan per pendaftar dan bisa dilihat dari daftar "Hasil peserta terdaftar" di halaman masuk, lengkap infografis grafik skor dengan garis ambang batas.

Agar aktif, jalankan isi `peserta-hasil.sql` sekali di Supabase Dashboard > SQL Editor (atau bagian akhir `supabase.sql`). Sebelum tabel itu dibuat, website memakai penyimpanan perangkat (localStorage) sebagai cadangan.

## Bank soal dan pengacakan

Bank SKD berisi 350 soal (tabel `soal` 110 + `bank_soal` 240: TWK 110, TIU 115, TKP 125) dan bank SKB 600 soal (10 per formasi, 60 formasi). Soal tambahan disusun orisinal mengikuti kisi-kisi KepmenPANRB 674/2026 dan materi pokok/tugas jabatan formasi, dengan rujukan topik dari materi kisi-kisi dan contoh soal berpembahasan di web; bukan soal resmi atau bocoran. Tiap ujian mengambil TWK 30, TIU 35, TKP 45, dan SKB 5 tanpa pengulangan dalam satu ujian. Set soal dikoordinasikan antar nomor peserta 1-10 dalam sesi jam yang sama agar tumpang-tindih antar peserta seminimal mungkin, berganti pada sesi berikutnya, dan urutan soal serta opsi A-E diacak per login (kunci/bobot TKP dipetakan ulang). Jalankan `bank-baru.sql` sekali di SQL Editor Supabase agar tambahan 180 soal SKD dan 420 soal SKB juga masuk tabel database; sebelum itu bank yang sama sudah tertanam di `index.html` sehingga situs tetap memakai bank penuh.
