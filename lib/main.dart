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
        '/transition': (context) => const TransitionExamplePage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/interactive') {
          return PageRouteBuilder(
            pageBuilder: (_, animation, __) => const InteractiveAnimationPage(),
            transitionsBuilder: (_, animation, __, child) {
              final offset = Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(animation);
              return SlideTransition(position: offset, child: child);
            },
          );
        }
        return null;
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pertemuan 9 - Animation Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/implicit'),
              child: const Text('1. Implicit Animation'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/explicit'),
              child: const Text('2. Explicit Animation'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/interactive'),
              child: const Text('3. Interactive Animation (Custom Route)'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/transition'),
              child: const Text('4. Transition Example'),
            ),
          ],
        ),
      ),
    );
  }
}
