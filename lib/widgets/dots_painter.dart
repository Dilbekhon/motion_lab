import 'dart:math' as math;

import 'package:flutter/material.dart';

class DotsPainter extends CustomPainter {
  DotsPainter(this.progress) : super(repaint: progress);

  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.teal;

    for (int i = 0; i < 3; i++) {
      final phase = (progress.value + i / 3) * 2 * math.pi;

      final radius = 7 + 4 * math.sin(phase);

      canvas.drawCircle(
        Offset(size.width / 2 + (i - 1) * 32, size.height / 2),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(DotsPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
