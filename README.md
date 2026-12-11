# Aplikasi Wisata Sumatera Utara (Responsif & Multi-Screen)

## Identitas
- **Nama**: Ahmad Zulfan Hafiz Harahap
- **NIM**: 4243250024
- **Kelas**: PSIK24D
- **Mata Kuliah**: Pemrograman Mobile

## Tangkapan Layar
| Perangkat | Halaman Daftar | Halaman Detail |
| :--- | :--- | :--- |
| Ponsel (`< 600 dp`) | ![Daftar Ponsel](screenshots/daftarhp.png) | ![Detail Ponsel](screenshots/tentanghp.png) |
| Tablet (`>= 840 dp`) | ![Daftar Tablet](screenshots/daftartab.png) | ![Detail Tablet](screenshots/tentangtab.png) |

## Keputusan Desain Responsif
Aplikasi ini memisahkan keputusan tata letak responsif berdasarkan cakupannya menggunakan `MediaQuery.sizeOf(context)` dan `LayoutBuilder`. Pada tingkat aplikasi (`KerangkaNavigasi` di `lib/main.dart`), `MediaQuery.sizeOf(context).width` dipakai untuk menentukan jenis navigasi utama: `NavigationBar` di bagian bawah ketika lebar layar kurang dari `840 dp` dan `NavigationRail` di sisi kiri ketika lebar mencapai `840 dp` ke atas. Batas `840 dp` mengikuti standar *window size classes* Material Design 3 untuk kategori *expanded*. Penggunaan `MediaQuery.sizeOf` lebih efisien karena hanya memicu *rebuild* saat dimensi layar berubah, bukan saat properti lain seperti *padding* sistem berubah.

Sebaliknya, `HalamanDaftar` dan `HalamanDetail` menggunakan `LayoutBuilder` karena kedua halaman tersebut harus membaca batasan ruang aktual (*constraints*) yang tersisa di dalam badan halaman, terutama setelah sebagian lebar layar diambil oleh `NavigationRail`. Pada `HalamanDaftar`, jumlah kolom `GridView.builder` berubah secara adaptif: 2 kolom untuk lebar di bawah `600 dp`, 3 kolom untuk `600–899 dp`, dan 4 kolom untuk `900 dp` ke atas. Pada `HalamanDetail`, batas `700 dp` digunakan untuk beralih dari susunan vertikal (`ListView`) ke susunan berdampingan (`Row` dengan `Expanded`) agar banner dan informasi tetap proporsional tanpa *overflow*.

## Pernyataan Penggunaan AI
Sebagian kerangka kode awal dan dokumentasi proyek ini disusun dengan bantuan asisten AI, kemudian ditinjau, disesuaikan, dan diuji secara mandiri.

## Catatan Menjalankan Proyek
```bash
flutter pub get
flutter analyze
flutter test
flutter run
```