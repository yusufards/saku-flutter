# Saku — Flutter Mobile App

Implementasi aplikasi mobile **Saku** menggunakan Flutter (Material 3) dan font **Plus Jakarta Sans**, selaras dengan prototype dan [DESIGN.md](../saku/DESIGN.md).

## Layar yang Tersedia
1. **Beranda** — header gradasi teal-ke-mint, saldo dengan desimal abu-abu, tombol pil `KIRIM` / `TERIMA`, karusel kartu kantong (`BISNIS`, `TABUNGAN`, `LIBURAN`).
2. **Analitik** — tab periode (`HARI`, `MINGGU`, `BULAN`, `TAHUN`), grafik batang interaktif dengan tooltip nilai, grid 2×2 metrik.
3. **Transaksi** — banner `Ajak teman` yang bisa ditutup, filter periode, daftar transaksi dikelompokkan per tanggal.
4. **Kirim Uang** — pemilih penerima, tampilan nominal `Rp` yang bisa diketuk untuk **numpad custom**, pilihan nominal cepat (`Rp 100rb`, `Rp 250rb`, `Rp 500rb`, `Rp 1jt`), ringkasan biaya admin `Rp 0`.
5. **Berhasil** — konfirmasi transfer tenang, struk ringkas dengan nomor referensi, tombol kembali ke Beranda & bagikan bukti.
6. **Pengaturan** — profil akun (`PRIBADI` / `BISNIS`), switch login biometrik, sembunyikan saldo, notifikasi, ubah PIN, dan kartu terhubung.

## Cara Build APK Tanpa Install Flutter (GitHub Actions)
1. Buat repository baru di GitHub (misal `saku-flutter`).
2. Upload **isi folder `saku_flutter/`** (termasuk folder `.github/`) ke branch `main`.
3. Buka tab **Actions** di GitHub → workflow **Build Saku APK** akan berjalan otomatis.
4. Setelah selesai (tanda centang hijau), buka run tersebut lalu download artifact **`saku-android-apk`** → ekstrak → install **`app-release.apk`** di HP Android kamu.

## Cara Menjalankan Lokal (Jika Flutter SDK Sudah Terpasang)
```bash
cd saku_flutter
flutter create .
flutter pub get
flutter run
```
