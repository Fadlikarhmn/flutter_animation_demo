import 'package:flutter/material.dart';

import 'pages/implicit_animation_page.dart';
import 'pages/explicit_animation_page.dart';
import 'pages/interactive_animation_page.dart';
import 'pages/transition_example_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animations Demo',
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/implicit': (context) => const ImplicitAnimationPage(),
        '/explicit': (context) => const ExplicitAnimationPage(),
        '/interactive': (context) => const InteractiveAnimationPage(),
        '/transition': (context) => const TransitionExamplePage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Animations Demo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _HomeMenuButton(
            title: 'Implicit Animation',
            icon: Icons.auto_awesome,
            routeName: '/implicit',
          ),
          _HomeMenuButton(
            title: 'Explicit Animation',
            icon: Icons.motion_photos_on,
            routeName: '/explicit',
          ),
          _HomeMenuButton(
            title: 'Interactive Animation',
            icon: Icons.touch_app,
            routeName: '/interactive',
          ),
          _HomeMenuButton(
            title: 'Transition Example',
            icon: Icons.swap_horiz,
            routeName: '/transition',
          ),
        ],
      ),
    );
  }
}

class _HomeMenuButton extends StatelessWidget {
  const _HomeMenuButton({
    required this.title,
    required this.icon,
    required this.routeName,
  });

  final String title;
  final IconData icon;
  final String routeName;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.pushNamed(context, routeName),
      ),
    );
  }
}
