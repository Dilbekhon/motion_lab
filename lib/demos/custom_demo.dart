import 'package:flutter/material.dart';

import '../widgets/wave_painter.dart';
import '../widgets/ring_painter.dart';
import '../widgets/dots_painter.dart';

class CustomDemo extends StatefulWidget {
  const CustomDemo({super.key});

  @override
  State<CustomDemo> createState() => _CustomDemoState();
}

class _CustomDemoState extends State<CustomDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  double _target = 0.75;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('6 · Custom')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Animated wave', style: TextStyle(fontSize: 22)),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: ColoredBox(
              color: Colors.teal.shade50,
              child: SizedBox(
                height: 180,
                child: CustomPaint(
                  painter: WavePainter(_controller, Colors.teal),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text('Progress ring', style: TextStyle(fontSize: 22)),
          const SizedBox(height: 16),
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: _target),
              duration: const Duration(seconds: 2),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return SizedBox(
                  width: 180,
                  height: 180,
                  child: CustomPaint(
                    painter: RingPainter(value),
                    child: Center(
                      child: Text(
                        '${(value * 100).round()}%',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Slider(
            value: _target,
            onChanged: (value) {
              setState(() => _target = value);
            },
          ),
          const SizedBox(height: 24),
          const Text('Loading dots', style: TextStyle(fontSize: 22)),
          SizedBox(
            height: 80,
            child: CustomPaint(
              painter: DotsPainter(_controller),
              child: const SizedBox.expand(),
            ),
          ),
          Center(
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  if (_controller.isAnimating) {
                    _controller.stop();
                  } else {
                    _controller.repeat();
                  }
                });
              },
              child: Text(_controller.isAnimating ? 'Pause' : 'Resume'),
            ),
          ),
        ],
      ),
    );
  }
}
