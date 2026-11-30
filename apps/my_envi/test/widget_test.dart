import 'package:flutter_test/flutter_test.dart';
import 'package:my_envi/main.dart';

void main() {
  testWidgets('My Envi renders welcome screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyEnviApp());
    await tester.pump();

    expect(find.text('My Envi'), findsOneWidget);
    expect(find.text('Waste Management Untuk\nLingkungan Yang Maju'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });
}