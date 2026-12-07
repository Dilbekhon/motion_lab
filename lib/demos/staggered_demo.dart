import 'package:flutter/material.dart';

class StaggeredDemo extends StatefulWidget {
  const StaggeredDemo({super.key});

  @override
  State<StaggeredDemo> createState() => _StaggeredDemoState();
}

class _StaggeredDemoState extends State<StaggeredDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  );

  late final _opacity = _controller.drive(
    CurveTween(curve: const Interval(0.0, 0.25)),
  );

  late final _width = _controller
      .drive(
        CurveTween(curve: const Interval(0.25, 0.6, curve: Curves.easeOut)),
      )
      .drive(Tween<double>(begin: 50, end: 200));

  late final _radius = _controller
      .drive(CurveTween(curve: const Interval(0.5, 0.8)))
      .drive(Tween<double>(begin: 4, end: 75));

  late final _color = _controller
      .drive(CurveTween(curve: const Interval(0.75, 1.0)))
      .drive(ColorTween(begin: Colors.indigo, end: Colors.orange));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('9 · Staggered'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StaggeredListDemo()),
              );
            },
            child: const Text('List entrance'),
          ),
        ],
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _opacity.value,
              child: Container(
                key: const ValueKey('staggered-box'),
                width: _width.value,
                height: 150,
                decoration: BoxDecoration(
                  color: _color.value,
                  borderRadius: BorderRadius.circular(_radius.value),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_controller.isCompleted) {
            _controller.reverse();
          } else {
            _controller.forward();
          }
        },
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}

class StaggeredListDemo extends StatefulWidget {
  const StaggeredListDemo({super.key});

  @override
  State<StaggeredListDemo> createState() => _StaggeredListDemoState();
}

class _StaggeredListDemoState extends State<StaggeredListDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List entrance')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (int i = 0; i < 5; i++)
            SlideTransition(
              position: _controller
                  .drive(
                    CurveTween(
                      curve: Interval(
                        i * 0.1,
                        i * 0.1 + 0.5,
                        curve: Curves.easeOut,
                      ),
                    ),
                  )
                  .drive(
                    Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero),
                  ),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle),
                  title: Text('Item ${i + 1}'),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.forward(from: 0),
        child: const Icon(Icons.replay),
      ),
    );
  }
}
