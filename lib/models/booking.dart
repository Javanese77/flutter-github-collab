class Booking {
  Booking({
    required this.bookingId,
    required this.nama,
    required this.email,
    required this.tipeKamar,
    required this.checkIn,
    required this.checkOut,
    required this.jumlahTamu,
    required this.hargaPerMalam,
  }) {
    if (bookingId.trim().isEmpty ||
        nama.trim().isEmpty ||
        email.trim().isEmpty ||
        tipeKamar.trim().isEmpty) {
      throw ArgumentError('Identitas booking tidak boleh kosong.');
    }
    if (jumlahTamu < 1) {
      throw ArgumentError.value(jumlahTamu, 'jumlahTamu', 'Minimal 1 tamu.');
    }
    if (hargaPerMalam < 0) {
      throw ArgumentError.value(
        hargaPerMalam,
        'hargaPerMalam',
        'Harga tidak boleh negatif.',
      );
    }
    final checkInDate = DateTime(checkIn.year, checkIn.month, checkIn.day);
    final checkOutDate = DateTime(checkOut.year, checkOut.month, checkOut.day);
    if (!checkOutDate.isAfter(checkInDate)) {
      throw ArgumentError('Tanggal check-out harus setelah check-in.');
    }
  }

  final String bookingId;
  final String nama;
  final String email;
  final String tipeKamar;
  final DateTime checkIn;
  final DateTime checkOut;
  final int jumlahTamu;
  final int hargaPerMalam;

  int get jumlahMalam {
    final mulai = DateTime(checkIn.year, checkIn.month, checkIn.day);
    final selesai = DateTime(checkOut.year, checkOut.month, checkOut.day);
    return selesai.difference(mulai).inDays;
  }

  int get totalBayar => jumlahMalam * hargaPerMalam;
}
