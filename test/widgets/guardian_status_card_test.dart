import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pocketrakshak/widgets/guardian_status_card.dart';

void main() {
  testWidgets('GuardianStatusCard shows title, subtitle, and responds to tap', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: GuardianStatusCard(
            title: 'QR Guard',
            subtitle: 'Scans payment QR codes before you pay',
            status: GuardianStatus.active,
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('QR Guard'), findsOneWidget);
    expect(find.text('Scans payment QR codes before you pay'), findsOneWidget);

    await tester.tap(find.byType(GuardianStatusCard));
    expect(tapped, isTrue);
  });
}
