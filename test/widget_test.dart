
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onlinebookstore/main.dart';
import 'package:onlinebookstore/models/book.dart';

void main() {
  test('formatInr formats Indian Rupee amounts correctly', () {
    expect(formatInr(299), '₹299');
    expect(formatInr(1299), '₹1,299');
    expect(formatInr(125000), '₹1,25,000');
  });

  testWidgets('BookStoreApp displays books in INR and supports cart flow',
      (WidgetTester tester) async {
    await tester.pumpWidget(const BookStoreApp());
    await tester.pump();

    expect(find.text('Kitaabghar'), findsOneWidget);
    expect(find.text('Atomic Habits'), findsWidgets);
    expect(find.text('₹499'), findsOneWidget);

    // Search for a specific book.
    await tester.enterText(find.byType(TextField), 'Wings');
    await tester.pump();

    expect(find.text('Wings of Fire'), findsWidgets);
    expect(find.text('Atomic Habits'), findsNothing);

    // Add the filtered book to the cart.
    await tester.tap(find.text('Add to Cart').first);
    await tester.pump();

    // Open cart screen.
    await tester.tap(find.byTooltip('Open cart'));
    await tester.pumpAndSettle();

    expect(find.text('Your Cart'), findsOneWidget);
    expect(find.text('Wings of Fire'), findsWidgets);
    expect(find.text('₹349'), findsWidgets);
  });
}
