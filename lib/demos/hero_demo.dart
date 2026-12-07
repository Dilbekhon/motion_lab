import 'package:flutter/material.dart';

class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});

  static const colors = [Colors.red, Colors.green, Colors.blue, Colors.amber];

  static const labels = ['Red', 'Green', 'Blue', 'Amber'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('8 · Shared element')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.5,
        children: [
          for (int i = 0; i < colors.length; i++)
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      HeroDetail(index: i, color: colors[i], label: labels[i]),
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Hero(
                      tag: 'box-$i',
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: ColoredBox(
                          color: colors[i],
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Hero(
                    tag: 'title-$i',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        labels[i],
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class HeroDetail extends StatelessWidget {
  const HeroDetail({
    super.key,
    required this.index,
    required this.color,
    required this.label,
  });

  final int index;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('box-$index')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Hero(
              tag: 'box-$index',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  width: double.infinity,
                  height: 300,
                  color: color,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Hero(
              tag: 'title-$index',
              child: Material(
                color: Colors.transparent,
                child: Text(label, style: const TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(height: 16),
            const Text('The same Hero tag connects two routes.'),
          ],
        ),
      ),
    );
  }
}
