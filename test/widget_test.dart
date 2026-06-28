import 'package:flutter_test/flutter_test.dart';
import 'package:agroconnect_flutter/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const AgroConnectApp());

    expect(find.byType(AgroConnectApp), findsOneWidget);
  });
}

