import 'package:material_ui/material_ui.dart';

/// Halaman informasi aplikasi panduan wisata Sumatera Utara.
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: ListView(
        children: [
          SizedBox(
            height: 180,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned(
                  right: -20,
                  bottom: -24,
                  child: Icon(
                    Icons.explore,
                    size: 160,
                    color: skema.primary.withValues(alpha: 0.2),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 20,
                  right: 20,
                  child: Text(
                    'Panduan Wisata Sumatera Utara',
                    style: teks.headlineSmall?.copyWith(
                      color: skema.onPrimaryContainer,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.map_outlined),
            title: Text('Cakupan Wilayah'),
            subtitle: Text(
              'Destinasi alam, ekowisata, dan sejarah di Sumatera Utara',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.devices_outlined),
            title: Text('Desain Responsif'),
            subtitle: Text(
              'Menyesuaikan tata letak untuk ponsel, tablet, dan layar lebar',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.school_outlined),
            title: Text('Tugas Rutin 6 — Pemrograman Mobile'),
            subtitle: Text('Program Studi Ilmu Komputer, UNIMED'),
          ),
        ],
      ),
    );
  }
}
