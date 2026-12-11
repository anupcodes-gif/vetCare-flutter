import 'package:flutter_test/flutter_test.dart';
import 'package:vetcare/app.dart';

void main() {
  testWidgets('App starts on splash screen', (tester) async {
    await tester.pumpWidget(const VetCareApp());
    expect(find.text('Vet Care'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 4));
  });
}
