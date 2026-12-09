import 'package:flutter_test/flutter_test.dart';

import 'package:number_generator/main.dart';

void main() {
  testWidgets('Game starts and a guess moves to the next round',
          (WidgetTester tester) async {
        await tester.pumpWidget(const NumberGeneratorApp());

        // Initial screen
        expect(find.text('Number Generator'), findsOneWidget);
        expect(find.text('Round 1 of 10'), findsOneWidget);
        expect(find.text('Correct : 0'), findsOneWidget);
        expect(find.text('Incorrect : 0'), findsOneWidget);
        expect(find.text('?'), findsOneWidget);

        // Make a guess
        await tester.tap(find.text('Higher'));
        await tester.pumpAndSettle();

        // The new number is revealed and the next-round button appears
        expect(find.text('?'), findsNothing);
        expect(find.text('Next round'), findsOneWidget);
      });
}