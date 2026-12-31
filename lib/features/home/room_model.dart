import 'package:material_ui/material_ui.dart';

class Room {
  final String tipeKamar;
  final int hargaPerMalam;
  final int kapasitasTamu;
  final String deskripsi;
  final List<String> fasilitas;
  final IconData ikon;

  const Room({
    required this.tipeKamar,
    required this.hargaPerMalam,
    required this.kapasitasTamu,
    required this.deskripsi,
    required this.fasilitas,
    required this.ikon,
  });
}

const List<Room> sampleRooms = [
  Room(
    tipeKamar: 'Standard Cozy',
    hargaPerMalam: 350000,
    kapasitasTamu: 2,
    deskripsi:
        'Kamar nyaman dengan pencahayaan hangat dan kasur empuk untuk istirahat maksimal.',
    fasilitas: ['Wi-Fi Gratis', 'AC', 'TV', 'Air Mineral'],
    ikon: Icons.single_bed_rounded,
  ),
  Room(
    tipeKamar: 'Deluxe City View',
    hargaPerMalam: 550000,
    kapasitasTamu: 2,
    deskripsi:
        'Kamar lebih luas dengan jendela besar menghadap pemandangan kota di malam hari.',
    fasilitas: ['Wi-Fi Gratis', 'AC', 'Smart TV', 'Sarapan', 'Bathtub'],
    ikon: Icons.king_bed_rounded,
  ),
  Room(
    tipeKamar: 'Family Suite',
    hargaPerMalam: 850000,
    kapasitasTamu: 4,
    deskripsi:
        'Suite keluarga dengan ruang tamu terpisah dan dua tempat tidur ukuran queen.',
    fasilitas: [
      'Wi-Fi Gratis',
      'AC',
      'Smart TV',
      'Sarapan 4 Orang',
      'Kulkas Mini',
    ],
    ikon: Icons.weekend_rounded,
  ),
  Room(
    tipeKamar: 'Executive Penthouse',
    hargaPerMalam: 1350000,
    kapasitasTamu: 4,
    deskripsi:
        'Pengalaman menginap premium di lantai atas dengan layanan kamar 24 jam.',
    fasilitas: [
      'Wi-Fi Gratis',
      'AC',
      'Balkon Pribadi',
      'Sarapan',
      'Bathtub',
      'Akses Lounge',
    ],
    ikon: Icons.apartment_rounded,
  ),
];

String formatRupiah(int amount) {
  final str = amount.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    final reverseIndex = str.length - i;
    buffer.write(str[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('.');
    }
  }
  return 'Rp $buffer';
}
