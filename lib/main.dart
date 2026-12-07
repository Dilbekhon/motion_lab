import 'demos/hero_demo.dart';
import 'demos/precanned_demo.dart';
import 'demos/animated_list_demo.dart';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show timeDilation;

import 'demos/tween_demo.dart';
import 'demos/implicit_demo.dart';
import 'demos/explicit_demo.dart';
import 'demos/staggered_demo.dart';
import 'demos/physics_demo.dart';

void main() {
  timeDilation = 1.0;
  runApp(const MotionLabApp());
}

class MotionLabApp extends StatelessWidget {
  const MotionLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Motion Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const demos = [
    '1 · Tween',
    '2 · Physics',
    '3 · Pre-canned',
    '4 · Implicit',
    '5 · Explicit',
    '6 · Custom',
    '7 · Lottie / Rive',
    '8 · Shared element',
    '9 · Staggered',
    '10 · Animated list',
  ];

  Widget demoScreen(int index) {
    switch (index) {
      case 2:
        return const PrecannedDemo();
      case 7:
        return const HeroDemo();
      case 9:
        return const AnimatedListDemo();

      case 0:
        return const TweenDemo();
      case 1:
        return const PhysicsDemo();
      case 3:
        return const ImplicitDemo();
      case 4:
        return const ExplicitDemo();
      case 8:
        return const StaggeredDemo();
      default:
        return Scaffold(
          appBar: AppBar(title: Text(demos[index])),
          body: const Center(child: Text('Coming soon')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Motion Lab')),
      body: ListView.separated(
        itemCount: demos.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(demos[index]),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => demoScreen(index)),
              );
            },
          );
        },
      ),
    );
  }
}
