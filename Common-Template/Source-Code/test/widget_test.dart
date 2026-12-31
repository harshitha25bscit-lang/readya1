import 'package:dogparksnear/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('READYA shows splash screen then auth screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ReadyaApp());

    expect(find.text('READYA'), findsOneWidget);
    expect(find.text('Ready. Set. Go.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Sign In to READYA'), findsOneWidget);
  });
}
