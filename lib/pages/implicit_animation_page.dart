import 'package:flutter/material.dart';

class ImplicitAnimationPage extends StatefulWidget {
  const ImplicitAnimationPage({super.key});

  @override
  State<ImplicitAnimationPage> createState() => _ImplicitAnimationPageState();
}

class _ImplicitAnimationPageState extends State<ImplicitAnimationPage> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Implicit Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: _expanded ? 220 : 120,
              height: _expanded ? 220 : 120,
              decoration: BoxDecoration(
                color: _expanded ? Colors.indigo : Colors.blue,
                borderRadius: BorderRadius.circular(_expanded ? 40 : 12),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Implicit',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => _expanded = !_expanded),
              child: const Text('Toggle Animation'),
            ),
          ],
        ),
      ),
    );
  }
}
