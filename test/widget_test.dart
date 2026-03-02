import 'package:flutter_test/flutter_test.dart';
import 'package:simple_calculator_app/main.dart';

void main() {
  testWidgets('App renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const SimpleCalculatorApp());

    // Pastikan widget utama tampil
    expect(find.byType(SimpleCalculatorApp), findsOneWidget);

    // Pastikan tombol angka dan operator ada
    expect(find.text('1'), findsOneWidget);
    expect(find.text('+'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
  });

  testWidgets('Performs addition correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const SimpleCalculatorApp());

    await tester.tap(find.text('2'));
    await tester.pump();

    await tester.tap(find.text('+'));
    await tester.pump();

    await tester.tap(find.text('3'));
    await tester.pump();

    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('5'), findsOneWidget);
  });

  testWidgets('Performs multiplication correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const SimpleCalculatorApp());

    await tester.tap(find.text('4'));
    await tester.pump();

    await tester.tap(find.text('*'));
    await tester.pump();

    await tester.tap(find.text('2'));
    await tester.pump();

    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('8'), findsOneWidget);
  });

  testWidgets('Handles division by zero', (WidgetTester tester) async {
    await tester.pumpWidget(const SimpleCalculatorApp());

    await tester.tap(find.text('6'));
    await tester.pump();

    await tester.tap(find.text('/'));
    await tester.pump();

    await tester.tap(find.text('0'));
    await tester.pump();

    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('Error'), findsOneWidget);
  });
}
