import 'package:flutter/material.dart';

class TransitionExamplePage extends StatelessWidget {
  const TransitionExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transition Example')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (_, animation, _) => Scaffold(
                  appBar: AppBar(title: const Text('Halaman Tujuan')),
                  body: const Center(child: Text('Transisi FadeTransition')),
                ),
                transitionsBuilder: (_, animation, _, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
              ),
            );
          },
          child: const Text('Buka Halaman dengan FadeTransition'),
        ),
      ),
    );
  }
}
