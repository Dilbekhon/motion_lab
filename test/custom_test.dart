import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motion_lab/demos/custom_demo.dart';
import 'package:motion_lab/widgets/ring_painter.dart';
import 'package:motion_lab/widgets/wave_painter.dart';

void main() {
  test('RingPainter repaints when progress changes', () {
    expect(RingPainter(0.5).shouldRepaint(RingPainter(0.5)), isFalse);

    expect(RingPainter(0.75).shouldRepaint(RingPainter(0.5)), isTrue);
  });

  testWidgets('Custom wave runs without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: CustomDemo()));

    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(
      find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is WavePainter,
      ),
      findsOneWidget,
    );

    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
