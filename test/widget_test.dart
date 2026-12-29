import 'package:flutter_test/flutter_test.dart';
import 'package:champions_companion/main.dart';

void main() {
  testWidgets('Champions Companion starts correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ChampionsCompanionApp());

    expect(find.text('CHAMPIONS COMPANION'), findsOneWidget);
    expect(find.text('Cerca un Pokémon'), findsOneWidget);
    expect(find.text('Formato di lotta'), findsOneWidget);
  });
}
