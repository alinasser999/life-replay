import 'package:flutter_test/flutter_test.dart';
import 'package:life_replay/main.dart';

void main() {
  testWidgets('App renders onboarding screen', (WidgetTester tester) async {
    await tester.pumpWidget(const LifeReplayApp());
    expect(find.text('Welcome to Your Life'), findsOneWidget);
  });
}
