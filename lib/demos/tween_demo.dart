import 'dart:math' as math;

import 'package:flutter/material.dart';

class TweenDemo extends StatefulWidget {
  const TweenDemo({super.key});

  @override
  State<TweenDemo> createState() => _TweenDemoState();
}

class _TweenDemoState extends State<TweenDemo> {
  double _target = 0;
  Curve _curve = Curves.linear;

  static const curves = <String, Curve>{
    'Linear': Curves.linear,
    'Ease in': Curves.easeIn,
    'Ease out cubic': Curves.easeOutCubic,
    'Elastic out': Curves.elasticOut,
    'Bounce out': Curves.bounceOut,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('1 · Tween')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TweenAnimationBuilder<Color?>(
              tween: ColorTween(
                begin: Colors.grey,
                end: _target == 1 ? Colors.teal : Colors.grey,
              ),
              duration: const Duration(seconds: 1),
              builder: (context, color, child) {
                return Container(
                  width: 280,
                  height: 220,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Center(child: child),
                );
              },
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: _target),
                duration: const Duration(seconds: 1),
                curve: _curve,
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(value * 160 - 80, 0),
                    child: Transform.rotate(
                      angle: value * 2 * math.pi,
                      child: child,
                    ),
                  );
                },
                child: const FlutterLogo(size: 80),
              ),
            ),
            const SizedBox(height: 24),
            DropdownButton<Curve>(
              value: _curve,
              items: curves.entries.map((entry) {
                return DropdownMenuItem<Curve>(
                  value: entry.value,
                  child: Text(entry.key),
                );
              }).toList(),
              onChanged: (curve) {
                if (curve != null) {
                  setState(() => _curve = curve);
                }
              },
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                setState(() {
                  _target = _target == 0 ? 1 : 0;
                });
              },
              child: const Text('Animate'),
            ),
          ],
        ),
      ),
    );
  }
}
