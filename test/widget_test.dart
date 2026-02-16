import 'package:flutter_test/flutter_test.dart';
import 'package:taqwa_tracker/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const TaqwaTrackerApp());
    expect(find.text('Taqwa Tracker'), findsOneWidget);
  });
}
