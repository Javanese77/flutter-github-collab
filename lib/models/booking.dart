class Booking {
  final String bookingId;
  final String nama;
  final String email;
  final String tipeKamar;
  final DateTime checkIn;
  final DateTime checkOut;
  final int jumlahTamu;
  final int hargaPerMalam;

  const Booking({
    required this.bookingId,
    required this.nama,
    required this.email,
    required this.tipeKamar,
    required this.checkIn,
    required this.checkOut,
    required this.jumlahTamu,
    required this.hargaPerMalam,
  });

  int get jumlahMalam {
    final days = checkOut.difference(checkIn).inDays;
    return days > 0 ? days : 0;
  }

  int get totalBayar => jumlahMalam * hargaPerMalam;
}
