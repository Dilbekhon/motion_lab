import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class PhysicsDemo extends StatefulWidget {
  const PhysicsDemo({super.key});

  @override
  State<PhysicsDemo> createState() => _PhysicsDemoState();
}

class _PhysicsDemoState extends State<PhysicsDemo>
    with TickerProviderStateMixin {
  late final AnimationController _spring;
  late final AnimationController _gravity;

  Alignment _alignment = Alignment.center;

  Animation<Alignment> _movement = const AlwaysStoppedAnimation(
    Alignment.center,
  );

  bool _dropping = false;

  @override
  void initState() {
    super.initState();

    _spring = AnimationController.unbounded(vsync: this);

    _spring.addListener(() {
      setState(() => _alignment = _movement.value);
    });

    _gravity = AnimationController(vsync: this);

    _gravity.addStatusListener((status) {
      if (status == AnimationStatus.completed && _dropping) {
        _dropping = false;

        Future.microtask(() {
          if (!mounted) return;

          _gravity.animateWith(
            SpringSimulation(
              const SpringDescription(mass: 1, stiffness: 100, damping: 8),
              1,
              1,
              -4,
            ),
          );
        });
      }
    });
  }

  void _release(Offset velocity, Size size) {
    _movement = _spring.drive(
      AlignmentTween(begin: _alignment, end: Alignment.center),
    );

    final speed = Offset(
      velocity.dx / size.width,
      velocity.dy / size.height,
    ).distance;

    _spring.animateWith(
      SpringSimulation(
        const SpringDescription(mass: 1, stiffness: 180, damping: 12),
        0,
        1,
        -speed,
      ),
    );
  }

  void _drop() {
    _gravity.stop();
    _gravity.value = 0;
    _dropping = true;

    _gravity.animateWith(GravitySimulation(2.0, 0, 1, 0));
  }

  @override
  void dispose() {
    _spring.dispose();
    _gravity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('2 · Physics')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('Drag and release the logo'),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.biggest;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onPanDown: (_) => _spring.stop(),
                  onPanUpdate: (details) {
                    setState(() {
                      _alignment += Alignment(
                        details.delta.dx / (size.width / 2),
                        details.delta.dy / (size.height / 2),
                      );
                    });
                  },
                  onPanEnd: (details) =>
                      _release(details.velocity.pixelsPerSecond, size),
                  onPanCancel: () => _release(Offset.zero, size),
                  child: Align(
                    alignment: _alignment,
                    child: const Card(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: FlutterLogo(size: 80),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          SizedBox(
            height: 180,
            child: AnimatedBuilder(
              animation: _gravity,
              builder: (context, child) {
                return Align(
                  alignment: Alignment(0, -1 + _gravity.value * 2),
                  child: child,
                );
              },
              child: Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _drop, child: const Text('Drop')),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
