import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

/// Halaman detail destinasi wisata dengan susunan adaptif (vertikal vs berdampingan)
/// serta penanganan ID yang tidak ditemukan.
class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  /// Bernilai null apabila parameter ID pada URL tidak valid atau tidak ditemukan.
  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    if (d == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Destinasi tidak ditemukan')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.search_off, size: 64),
                const SizedBox(height: 16),
                const Text(
                  'Destinasi tidak ditemukan',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => context.go('/'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke daftar'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    // Banner gambar dengan Stack untuk menumpuk label kategori di atas visual ikon.
    final banner = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: d.warna.withValues(alpha: 0.15),
              child: Center(
                child: Icon(d.ikon, size: 120, color: d.warna),
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: Chip(
              avatar: Icon(d.ikon, size: 18, color: d.warna),
              label: Text(d.kategori),
              backgroundColor: skema.surface,
            ),
          ),
        ],
      ),
    );

    final info = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(d.nama, style: teks.headlineSmall),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.location_on_outlined, size: 18, color: skema.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  d.kabupatenKota,
                  style: teks.titleSmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 18,
                color: skema.primary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Tiket masuk: ${d.labelHarga}',
                  style: teks.titleMedium?.copyWith(
                    color: skema.primary,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text('Tentang Destinasi', style: teks.titleSmall),
          const SizedBox(height: 6),
          Text(d.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Layar lebar: tampilkan banner dan info secara berdampingan.
          if (constraints.maxWidth >= 700) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: banner,
                    ),
                  ),
                ),
                Expanded(child: SingleChildScrollView(child: info)),
              ],
            );
          }

          // Layar sempit: susun vertikal di dalam ListView.
          return ListView(children: [banner, info]);
        },
      ),
    );
  }
}
