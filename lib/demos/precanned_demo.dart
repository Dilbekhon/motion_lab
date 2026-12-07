import 'package:flutter/material.dart';
import 'package:animations/animations.dart';

class PrecannedDemo extends StatefulWidget {
  const PrecannedDemo({super.key});

  @override
  State<PrecannedDemo> createState() => _PrecannedDemoState();
}

class _PrecannedDemoState extends State<PrecannedDemo> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3 · Pre-canned'),
        actions: [
          IconButton(
            tooltip: 'Onboarding',
            icon: const Icon(Icons.slideshow),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OnboardingDemo()),
            ),
          ),
          IconButton(
            tooltip: 'Open dialog',
            icon: const Icon(Icons.open_in_new),
            onPressed: () {
              showModal<void>(
                context: context,
                configuration: const FadeScaleTransitionConfiguration(),
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Fade scale'),
                  content: const Text(
                    'This dialog fades and scales into view.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: PageTransitionSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, primary, secondary) {
          return FadeThroughTransition(
            animation: primary,
            secondaryAnimation: secondary,
            child: child,
          );
        },
        child: _tab == 0
            ? const Inbox(key: ValueKey('inbox'))
            : const Center(
                key: ValueKey('starred'),
                child: Text('No starred messages'),
              ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) {
          setState(() => _tab = i);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.inbox), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.star), label: 'Starred'),
        ],
      ),
    );
  }
}

class Inbox extends StatelessWidget {
  const Inbox({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        for (int i = 1; i <= 5; i++)
          OpenContainer<void>(
            transitionDuration: const Duration(milliseconds: 600),
            closedElevation: 0,
            closedColor: Theme.of(context).scaffoldBackgroundColor,
            closedBuilder: (context, open) => ListTile(
              leading: const Icon(Icons.mail_outline),
              title: Text('Message $i'),
              subtitle: const Text('Tap to open'),
              onTap: open,
            ),
            openBuilder: (context, close) => Scaffold(
              appBar: AppBar(title: Text('Message $i')),
              body: const Center(child: Text('The tile grew into this page.')),
            ),
          ),
      ],
    );
  }
}

class OnboardingDemo extends StatefulWidget {
  const OnboardingDemo({super.key});

  @override
  State<OnboardingDemo> createState() => _OnboardingDemoState();
}

class _OnboardingDemoState extends State<OnboardingDemo> {
  int _step = 0;
  bool _reverse = false;

  static const titles = ['Welcome', 'Explore animations', 'Ready to begin'];

  static const icons = [Icons.waving_hand, Icons.animation, Icons.check_circle];

  void _change(int next) {
    setState(() {
      _reverse = next < _step;
      _step = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: PageTransitionSwitcher(
        reverse: _reverse,
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, primary, secondary) {
          return SharedAxisTransition(
            animation: primary,
            secondaryAnimation: secondary,
            transitionType: SharedAxisTransitionType.horizontal,
            child: child,
          );
        },
        child: Center(
          key: ValueKey(_step),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icons[_step], size: 100, color: Colors.teal),
              const SizedBox(height: 24),
              Text(titles[_step], style: const TextStyle(fontSize: 28)),
              Text('Step ${_step + 1} of 3'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                onPressed: _step == 0 ? null : () => _change(_step - 1),
                child: const Text('Back'),
              ),
              FilledButton(
                onPressed: _step == 2
                    ? () => Navigator.pop(context)
                    : () => _change(_step + 1),
                child: Text(_step == 2 ? 'Finish' : 'Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
