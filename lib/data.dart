import 'package:material_ui/material_ui.dart';

/// Model data destinasi wisata di Sumatera Utara.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupatenKota,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
  });

  final int id;
  final String nama;
  final String kabupatenKota;
  final String kategori;
  final String deskripsi;

  /// Harga tiket masuk dalam Rupiah; nilai 0 berarti Gratis.
  final int hargaTiket;
  final IconData ikon;
  final Color warna;

  /// Mengembalikan label harga terformat ('Gratis' jika 0).
  String get labelHarga => hargaTiket == 0 ? 'Gratis' : hargaTiket.rupiah;
}

/// Daftar destinasi wisata unggulan Sumatera Utara.
const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    kabupatenKota: 'Kabupaten Samosir',
    kategori: 'Alam',
    deskripsi:
        'Danau vulkanik terbesar di Indonesia dengan Pulau Samosir di tengahnya, '
        'menyajikan panorama perbukitan hijau dan budaya Batak yang kental.',
    hargaTiket: 0,
    ikon: Icons.water,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupatenKota: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Kawasan konservasi orangutan Sumatera di tepi Taman Nasional Gunung '
        'Leuser yang populer untuk trekking hutan hujan tropis dan susur sungai.',
    hargaTiket: 50000,
    ikon: Icons.forest,
    warna: Color(0xFF2E7D32),
  ),
  Destinasi(
    id: 3,
    nama: 'Gunung Sibayak Berastagi',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Alam',
    deskripsi:
        'Gunung berapi aktif yang ramah pendaki pemula dengan kawah belerang '
        'berasap, pemandian air panas, dan panorama matahari terbit.',
    hargaTiket: 15000,
    ikon: Icons.terrain,
    warna: Color(0xFFEF6C00),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    kabupatenKota: 'Kota Medan',
    kategori: 'Sejarah & Budaya',
    deskripsi:
        'Istana Kesultanan Deli peninggalan tahun 1888 yang memadukan arsitektur '
        'Melayu, Islam, Spanyol, India, dan Italia dengan dominasi warna kuning.',
    hargaTiket: 10000,
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    kabupatenKota: 'Kabupaten Karo',
    kategori: 'Alam',
    deskripsi:
        'Air terjun setinggi 120 meter di bibir kaldera utara Danau Toba yang '
        'dikelilingi tebing curam dan hutan pinus sejuk.',
    hargaTiket: 10000,
    ikon: Icons.landscape,
    warna: Color(0xFF00838F),
  ),
  Destinasi(
    id: 6,
    nama: 'Masjid Raya Al-Mashun',
    kabupatenKota: 'Kota Medan',
    kategori: 'Sejarah & Budaya',
    deskripsi:
        'Masjid bersejarah kebanggaan Kota Medan berarsitektur Timur Tengah, '
        'India, dan Spanyol dengan kubah oktagonal yang megah.',
    hargaTiket: 0,
    ikon: Icons.mosque,
    warna: Color(0xFF37474F),
  ),
  Destinasi(
    id: 7,
    nama: 'Ekowisata Tangkahan',
    kabupatenKota: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Permata tersembunyi di perbatasan Taman Nasional Gunung Leuser yang '
        'terkenal dengan wisata gajah jinak, air terjun, dan sungai jernih.',
    hargaTiket: 40000,
    ikon: Icons.park,
    warna: Color(0xFF558B2F),
  ),
  Destinasi(
    id: 8,
    nama: 'Desa Wisata Tomok',
    kabupatenKota: 'Kabupaten Samosir',
    kategori: 'Sejarah & Budaya',
    deskripsi:
        'Gerbang wisata budaya di Pulau Samosir yang menyimpan makam batu kuno '
        'Raja Sidabutar, pertunjukan Sigale-gale, dan kerajinan ulos.',
    hargaTiket: 15000,
    ikon: Icons.museum,
    warna: Color(0xFF8D6E63),
  ),
];

/// Mencari destinasi berdasarkan [id]; mengembalikan null jika tidak ditemukan.
Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}

/// Extension untuk memformat bilangan bulat menjadi format mata uang Rupiah.
extension Rupiah on int {
  String get rupiah {
    final pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}
