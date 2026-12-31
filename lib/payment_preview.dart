import 'package:material_ui/material_ui.dart';

import 'features/payment/payment_page.dart';
import 'models/booking.dart';
import 'models/hotel_room.dart';

void main() {
  const room = HotelRoom(
    id: 'preview-deluxe',
    nama: 'Kamar Deluxe',
    deskripsi: 'Kamar nyaman dengan sarapan.',
    hargaPerMalam: 650000,
    kapasitasTamu: 2,
  );
  final booking = Booking(
    bookingId: 'SW-2027-001',
    nama: 'Ayu Pratama',
    email: 'ayu@example.com',
    tipeKamar: room.nama,
    checkIn: DateTime(2027, 1, 10),
    checkOut: DateTime(2027, 1, 12),
    jumlahTamu: 2,
    hargaPerMalam: room.hargaPerMalam,
  );

  runApp(
    MaterialApp(
      title: 'SleepWell Payment Preview',
      home: PaymentPage(booking: booking),
    ),
  );
}
