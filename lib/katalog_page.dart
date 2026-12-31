import 'package:material_ui/material_ui.dart';

class Produk {
  final String nama;
  final String harga;
  final String kategori;
  final IconData ikon;

  const Produk({
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.ikon,
  });
}

class KatalogPage extends StatelessWidget {
  const KatalogPage({super.key});

  static const List<Produk> _daftarProduk = [
    Produk(
      nama: 'Tas Ransel',
      harga: 'Rp 185.000',
      kategori: 'Aksesoris',
      ikon: Icons.backpack,
    ),
    Produk(
      nama: 'Botol Minum',
      harga: 'Rp 65.000',
      kategori: 'Perlengkapan',
      ikon: Icons.local_drink,
    ),
    Produk(
      nama: 'Headphone Wireless',
      harga: 'Rp 275.000',
      kategori: 'Elektronik',
      ikon: Icons.headphones,
    ),
    Produk(
      nama: 'Jam Tangan',
      harga: 'Rp 210.000',
      kategori: 'Aksesoris',
      ikon: Icons.watch,
    ),
    Produk(
      nama: 'Buku Catatan',
      harga: 'Rp 35.000',
      kategori: 'Alat Tulis',
      ikon: Icons.menu_book,
    ),
    Produk(
      nama: 'Jaket Kasual',
      harga: 'Rp 240.000',
      kategori: 'Pakaian',
      ikon: Icons.checkroom,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk'),
        backgroundColor: colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: _daftarProduk.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.78,
          ),
          itemBuilder: (context, index) {
            final produk = _daftarProduk[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      color: colorScheme.primaryContainer,
                      child: Icon(
                        produk.ikon,
                        size: 48,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          produk.kategori,
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          produk.nama,
                          style: textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          produk.harga,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
