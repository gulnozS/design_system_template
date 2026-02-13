import 'package:flutter_test/flutter_test.dart';

import 'package:design_system_template/src/app.dart';

void main() {
  testWidgets('renders design system demo shell', (WidgetTester tester) async {
    await tester.pumpWidget(const DesignSystemApp());

    expect(find.text('Design System Template'), findsAtLeastNWidgets(1));
    expect(find.text('Typography Scale'), findsOneWidget);
  });
}
