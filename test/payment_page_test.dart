import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_github_collab/features/payment/payment_page.dart';
import 'package:flutter_github_collab/features/payment/sample_rooms.dart';
import 'package:flutter_github_collab/models/booking.dart';

void main() {
  Booking createBooking({DateTime? checkIn, DateTime? checkOut}) {
    return Booking(
      bookingId: 'SW-2026-001',
      nama: 'Ayu',
      email: 'ayu@example.com',
      tipeKamar: sampleRooms.first.nama,
      checkIn: checkIn ?? DateTime(2026, 12, 31, 15),
      checkOut: checkOut ?? DateTime(2027, 1, 2, 11),
      jumlahTamu: 2,
      hargaPerMalam: sampleRooms.first.hargaPerMalam,
    );
  }

  test('booking menghitung malam dan total dari tanggal kalender', () {
    final booking = createBooking();

    expect(booking.jumlahMalam, 2);
    expect(booking.totalBayar, 1300000);
  });

  test(
    'booking menolak tanggal check-out sebelum atau sama dengan check-in',
    () {
      expect(
        () => createBooking(
          checkIn: DateTime(2026, 12, 31),
          checkOut: DateTime(2026, 12, 31, 23),
        ),
        throwsArgumentError,
      );
    },
  );

  testWidgets('memilih metode bayar dan menampilkan bukti booking lunas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(home: PaymentPage(booking: createBooking())),
    );

    expect(find.text('Rp 1.300.000'), findsNWidgets(2));
    expect(find.text(PaymentStatus.pending.label), findsOneWidget);

    await tester.tap(find.text(PaymentMethod.eWallet.label));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bayar Rp 1.300.000'));
    await tester.pumpAndSettle();

    expect(find.text('Bukti booking'), findsOneWidget);
    expect(find.text('SW-2026-001'), findsOneWidget);
    expect(find.text(PaymentMethod.eWallet.label), findsOneWidget);
    expect(find.text('Lunas'), findsOneWidget);
  });
}
