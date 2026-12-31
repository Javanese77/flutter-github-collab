class HotelRoom {
  const HotelRoom({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.hargaPerMalam,
    required this.kapasitasTamu,
  });

  final String id;
  final String nama;
  final String deskripsi;
  final int hargaPerMalam;
  final int kapasitasTamu;
}
