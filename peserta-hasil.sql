-- Simulasi CAT BKN: tabel peserta terdaftar dan hasil tes
-- Jalankan SEKALI di Supabase Dashboard > SQL Editor (project simulasi-cat-bkn).
-- Nomor peserta 1-10 terkunci untuk nama yang terdaftar: peserta lain
-- (nama berbeda) ditolak situs, sedangkan nama yang sama boleh memulai
-- lagi tes dengan nomor yang sama setelah selesai; hasil terbaru
-- menggantikan hasil lama pada baris nomor itu (satu baris per peserta).
create table if not exists public.peserta_hasil (
  nomor int primary key check (nomor between 1 and 10),
  nama text not null,
  instansi text not null,
  formasi text not null,
  status text not null default 'terdaftar' check (status in ('terdaftar','selesai')),
  skor_twk int,
  skor_tiu int,
  skor_tkp int,
  total_skd int,
  skor_skb int,
  maks_skb int,
  benar_skb int,
  jml_skb int,
  benar_twk int,
  benar_tiu int,
  lulus_ambang boolean,
  terdaftar_pada timestamptz not null default now(),
  selesai_pada timestamptz,
  riwayat jsonb not null default '[]'::jsonb
);
alter table public.peserta_hasil enable row level security;
drop policy if exists "hasil peserta dapat dibaca publik" on public.peserta_hasil;
create policy "hasil peserta dapat dibaca publik"
  on public.peserta_hasil for select
  to anon, authenticated
  using (true);
drop policy if exists "peserta dapat mendaftar" on public.peserta_hasil;
create policy "peserta dapat mendaftar"
  on public.peserta_hasil for insert
  to anon, authenticated
  with check (status = 'terdaftar');
drop policy if exists "hasil hanya diisi sekali" on public.peserta_hasil;
drop policy if exists "peserta nama sama dapat memulai lagi" on public.peserta_hasil;
create policy "peserta nama sama dapat memulai lagi"
  on public.peserta_hasil for update
  to anon, authenticated
  using (true)
  with check (status in ('terdaftar','selesai'));
grant select, insert, update on public.peserta_hasil to anon, authenticated;

-- Bila tabel sudah ada dari versi sebelumnya, tambahkan kolom riwayat:
alter table public.peserta_hasil
  add column if not exists riwayat jsonb not null default '[]'::jsonb;
