import 'package:flutter_test/flutter_test.dart';

import 'package:claude_flutter_spike/app.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('Claude Flutter Spike'), findsOneWidget);
  });
}
