import 'package:motion_lab/demos/hero_demo.dart';
import 'package:motion_lab/demos/animated_list_demo.dart';
import 'package:motion_lab/demos/explicit_demo.dart';
import 'package:motion_lab/demos/staggered_demo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motion_lab/demos/implicit_demo.dart';

void main() {
  testWidgets('Animated box grows from 100 to 220', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ImplicitDemo()));

    final box = find.byKey(const ValueKey('animated-box'));

    expect(tester.getSize(box).width, 100);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final width = tester.getSize(box).width;

    expect(width, greaterThan(100));
    expect(width, lessThan(220));

    await tester.pumpAndSettle();

    expect(tester.getSize(box).width, 220);
  });

  testWidgets('Opacity reaches 1.0 after animation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ImplicitDemo()));

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    final fade = find.descendant(
      of: find.byKey(const ValueKey('animated-opacity')),
      matching: find.byType(FadeTransition),
    );

    final widget = tester.widget<FadeTransition>(fade);

    expect(widget.opacity.value, 1.0);
  });

  testWidgets('Explicit animation reaches 50 percent', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ExplicitDemo()));

    await tester.tap(find.text('Forward'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('50 %'), findsOneWidget);

    await tester.pumpAndSettle();
  });

  testWidgets('Staggered box reaches width 200', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: StaggeredDemo()));

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    final box = find.byKey(const ValueKey('staggered-box'));

    expect(tester.getSize(box).width, 200);
  });

  testWidgets('Animated list inserts and removes items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AnimatedListDemo()));

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    expect(find.text('Item 4'), findsOneWidget);

    await tester.pumpAndSettle();

    final row = find.ancestor(
      of: find.text('Item 4'),
      matching: find.byType(ListTile),
    );

    await tester.tap(
      find.descendant(of: row, matching: find.byIcon(Icons.close)),
    );

    await tester.pumpAndSettle();

    expect(find.text('Item 4'), findsNothing);
  });

  testWidgets('Hero opens the first detail screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HeroDemo()));

    await tester.tap(
      find.byWidgetPredicate(
        (widget) => widget is Hero && widget.tag == 'box-0',
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('box-0'), findsOneWidget);
  });
}
