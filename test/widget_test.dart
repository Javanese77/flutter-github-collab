import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_github_collab/main.dart';

void main() {
  testWidgets('SleepWell homepage renders room list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SleepWellApp());

    expect(find.text('SleepWell'), findsOneWidget);
    expect(find.text('Pilihan Kamar'), findsOneWidget);
    expect(find.text('Standard Cozy'), findsOneWidget);
    expect(find.text('Jelajah'), findsOneWidget);
    expect(find.text('Booking'), findsOneWidget);
    expect(find.text('Pembayaran'), findsOneWidget);
  });
}
