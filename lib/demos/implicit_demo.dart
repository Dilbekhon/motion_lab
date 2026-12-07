import 'package:flutter/material.dart';

class ImplicitDemo extends StatefulWidget {
  const ImplicitDemo({super.key});

  @override
  State<ImplicitDemo> createState() => _ImplicitDemoState();
}

class _ImplicitDemoState extends State<ImplicitDemo> {
  bool _big = false;
  int _count = 0;

  static const duration = Duration(milliseconds: 600);

  void _animate() {
    setState(() {
      _big = !_big;
      _count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('4 · Implicit')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedPadding(
              duration: duration,
              padding: EdgeInsets.all(_big ? 20 : 8),
              child: AnimatedContainer(
                key: const ValueKey('animated-box'),
                duration: duration,
                curve: Curves.easeInOut,
                width: _big ? 220 : 100,
                height: _big ? 220 : 100,
                decoration: BoxDecoration(
                  color: _big ? Colors.teal : Colors.orange,
                  borderRadius: BorderRadius.circular(_big ? 48 : 8),
                ),
                child: AnimatedAlign(
                  duration: duration,
                  curve: Curves.easeOutBack,
                  alignment: _big ? Alignment.bottomRight : Alignment.center,
                  child: const Padding(
                    padding: EdgeInsets.all(12),
                    child: Icon(Icons.star, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimatedOpacity(
              key: const ValueKey('animated-opacity'),
              opacity: _big ? 1.0 : 0.2,
              duration: const Duration(milliseconds: 400),
              child: AnimatedDefaultTextStyle(
                duration: duration,
                style: TextStyle(
                  color: _big ? Colors.teal : Colors.orange,
                  fontSize: _big ? 26 : 16,
                  fontWeight: FontWeight.bold,
                ),
                child: const Text('Hello, motion!'),
              ),
            ),
            const SizedBox(height: 24),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                );
              },
              child: Text(
                'Count: $_count',
                key: ValueKey(_count),
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _animate,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
