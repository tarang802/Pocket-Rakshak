import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pocketrakshak/app.dart';

void main() {
  testWidgets('PocketRakshakApp renders the home screen', (tester) async {
    await tester.pumpWidget(const PocketRakshakApp());

    expect(find.text('PocketRakshak'), findsWidgets);
    expect(find.text('QR Guard'), findsOneWidget);
    expect(find.text('Trust Score'), findsOneWidget);
    expect(find.text('Call Guard'), findsOneWidget);
  });
}
