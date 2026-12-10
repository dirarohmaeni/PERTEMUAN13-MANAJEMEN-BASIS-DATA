# Praktikum Manajemen Basis Data — Pertemuan 13 (`Subquery` & `View`)

Repositori ini memuat skrip SQL dan dokumentasi praktikum **Pertemuan 13: Subquery dan View** pada database **`akademik_p10`** menggunakan **MariaDB (XAMPP)** dan **phpMyAdmin**.

## Identitas Mahasiswa
- **Nama:** Dira Rohmaeni
- **NIM:** *312410465*
- **Kelas:** *I241E*

## Tautan Video Demonstrasi (Google Drive)
- **Video Praktikum Pertemuan 13 (9:16, 1080×1920):** [Tonton Video di Google Drive](https://drive.google.com/file/d/1k2NzrjRXotBdfTy41F3CTpxFIACuo7di/view?usp=sharing)
  > *Pastikan akses berbagi Google Drive diatur ke **Anyone with the link (Siapa saja yang memiliki link)** — **Viewer (Pelihat)**.*

## Struktur Repositori
- `sql/pertemuan13_subquery_view.sql` — Skrip SQL praktikum Pertemuan 13 (`IN`, `NOT EXISTS`, `v_detail_krs`, `v_rekap_krs`, dan laporan SKS di atas rata-rata).
- `akademik_p10.sql` — *Dump* database `akademik_p10`.
- `README.md` — Ringkasan praktikum dan tautan pengumpulan.

## Langkah Praktikum
1. Menjalankan **MySQL** di **XAMPP**, masuk ke **CMD** (`mysql -u root`), memilih database `akademik_p10`, dan memeriksa data tabel.
2. Mempraktikkan subquery **`IN`** dan **`NOT EXISTS`** serta menjelaskan perbedaannya.
3. Membuat **`VIEW`** detail KRS (`v_detail_krs`) dan rekap KRS (`v_rekap_krs`), lalu menampilkan jumlah mata kuliah serta total SKS.
4. Menampilkan laporan mahasiswa dengan total SKS di atas rata-rata dan memverifikasi *view* pada **phpMyAdmin**.
