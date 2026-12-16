-- Simulasi CAT BKN: riwayat tes per peserta (satu baris pendaftar tergabung)
-- Jalankan SEKALI di Supabase Dashboard > SQL Editor (project simulasi-cat-bkn).
-- Peserta nama sama yang tes berulang tetap satu baris di peserta_hasil;
-- hasil tes sebelumnya disimpan di kolom riwayat untuk grafik perkembangan.
alter table public.peserta_hasil
  add column if not exists riwayat jsonb not null default '[]'::jsonb;

-- ===== Percobaan ke-berapa + konsolidasi satu baris per nama+jabatan =====
-- Memulai ulang setelah penilaian dihitung percobaan berikutnya
-- (sudah selesai 2 kali -> mulai lagi adalah percobaan ke-3).
-- Peserta yang sama (nama+instansi+jabatan sama) yang percobaannya sempat
-- tercatat di nomor lain digabung ke nomor terkecilnya, lalu nomor lain
-- dikosongkan. Contoh: Maya Nurlena nomor 1 percobaan ke-1 dan nomor 2
-- percobaan ke-2 menjadi satu baris nomor 1 (riwayat ke-1, hasil utama
-- ke-2), nomor 2-10 kosong/belum terdaftar, mulai ulang = percobaan ke-3.
-- Jabatan berbeda tidak digabung. Aman dijalankan ulang (setelah tergabung
-- tidak ada lagi baris duplikat yang memenuhi syarat).
alter table public.peserta_hasil
  add column if not exists percobaan int;
update public.peserta_hasil
   set percobaan = jsonb_array_length(coalesce(riwayat, '[]'::jsonb)) + 1
 where percobaan is null;
do $$
declare
  r record;
  utama record;
  arsip jsonb;
  nomor_arsip int;
begin
  for r in
    select p.* from public.peserta_hasil p
     where p.status = 'selesai'
       and exists (select 1 from public.peserta_hasil q
                    where q.nomor < p.nomor
                      and lower(trim(q.nama)) = lower(trim(p.nama))
                      and q.instansi = p.instansi
                      and q.formasi = p.formasi
                      and q.status = 'selesai')
     order by p.selesai_pada
  loop
    select * into utama from public.peserta_hasil
     where lower(trim(nama)) = lower(trim(r.nama))
       and instansi = r.instansi and formasi = r.formasi
       and status = 'selesai'
     order by nomor limit 1;
    nomor_arsip := coalesce(utama.percobaan,
                     jsonb_array_length(coalesce(utama.riwayat, '[]'::jsonb)) + 1);
    arsip := jsonb_build_object(
      'percobaan', nomor_arsip,
      'terdaftar_pada', utama.terdaftar_pada,
      'selesai_pada', utama.selesai_pada,
      'instansi', utama.instansi, 'formasi', utama.formasi,
      'skor_twk', utama.skor_twk, 'skor_tiu', utama.skor_tiu,
      'skor_tkp', utama.skor_tkp, 'total_skd', utama.total_skd,
      'skor_skb', utama.skor_skb, 'maks_skb', utama.maks_skb,
      'benar_skb', utama.benar_skb, 'jml_skb', utama.jml_skb,
      'benar_twk', utama.benar_twk, 'benar_tiu', utama.benar_tiu,
      'lulus_ambang', utama.lulus_ambang);
    update public.peserta_hasil set
      riwayat = coalesce(utama.riwayat, '[]'::jsonb) || jsonb_build_array(arsip),
      percobaan = nomor_arsip + 1,
      skor_twk = r.skor_twk, skor_tiu = r.skor_tiu, skor_tkp = r.skor_tkp,
      total_skd = r.total_skd, skor_skb = r.skor_skb, maks_skb = r.maks_skb,
      benar_skb = r.benar_skb, jml_skb = r.jml_skb,
      benar_twk = r.benar_twk, benar_tiu = r.benar_tiu,
      lulus_ambang = r.lulus_ambang,
      terdaftar_pada = r.terdaftar_pada, selesai_pada = r.selesai_pada,
      status = 'selesai'
     where nomor = utama.nomor;
    delete from public.peserta_hasil where nomor = r.nomor;
  end loop;
end $$;

-- ===== Lanjut tes dari posisi terakhir =====
-- Peserta yang belum menyelesaikan dalam satu waktu, saat login kembali
-- nama+nomor sama, tes dilanjutkan dari posisi terakhir (soal, jawaban,
-- tanda ragu, fase SKD/SKB, sisa waktu), bukan dimulai dari awal.
alter table public.peserta_hasil
  add column if not exists progres jsonb;
