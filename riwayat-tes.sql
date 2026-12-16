-- Simulasi CAT BKN: riwayat tes per peserta (satu baris pendaftar tergabung)
-- Jalankan SEKALI di Supabase Dashboard > SQL Editor (project simulasi-cat-bkn).
-- Peserta nama sama yang tes berulang tetap satu baris di peserta_hasil;
-- hasil tes sebelumnya disimpan di kolom riwayat untuk grafik perkembangan.
alter table public.peserta_hasil
  add column if not exists riwayat jsonb not null default '[]'::jsonb;
