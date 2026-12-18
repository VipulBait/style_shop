import 'package:flutter_test/flutter_test.dart';
import 'package:shopping_app/main.dart';

void main() {
  testWidgets('welcome screen displays the shop and first slide', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Style Shop'), findsOneWidget);
    expect(
      find.text('EVERYDAY STYLE, MADE SIMPLE', findRichText: true),
      findsOneWidget,
    );
    expect(
      find.text('Find pieces\nthat feel like you.', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Continue', findRichText: true), findsOneWidget);
  });
}
