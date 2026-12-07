import 'package:flutter/material.dart';

class ExplicitDemo extends StatefulWidget {
  const ExplicitDemo({super.key});

  @override
  State<ExplicitDemo> createState() => _ExplicitDemoState();
}

class _ExplicitDemoState extends State<ExplicitDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _turns;

  AnimationStatus _status = AnimationStatus.dismissed;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _turns = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.addStatusListener((status) {
      setState(() => _status = status);
    });
  }

  @override
  void dispose() {
    _turns.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('5 · Explicit')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RotationTransition(
              turns: _turns,
              child: const FlutterLogo(size: 120),
            ),
            const SizedBox(height: 24),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Column(
                  children: [
                    Text(
                      '${(_controller.value * 100).round()} %',
                      style: const TextStyle(fontSize: 28),
                    ),
                    SizedBox(
                      width: 280,
                      child: Slider(
                        value: _controller.value,
                        onChanged: (value) {
                          _controller.stop();
                          _controller.value = value;
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
            Text('Status: ${_status.name}'),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                FilledButton(
                  onPressed: () => _controller.forward(),
                  child: const Text('Forward'),
                ),
                FilledButton(
                  onPressed: () => _controller.reverse(),
                  child: const Text('Reverse'),
                ),
                FilledButton(
                  onPressed: () => _controller.repeat(),
                  child: const Text('Repeat'),
                ),
                FilledButton(
                  onPressed: () => _controller.repeat(reverse: true),
                  child: const Text('Repeat reverse'),
                ),
                OutlinedButton(
                  onPressed: () => _controller.stop(),
                  child: const Text('Stop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
