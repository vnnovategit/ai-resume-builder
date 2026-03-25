import 'package:flutter/material.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = [
      'Built reusable Flutter UI components for faster delivery.',
      'Improved app usability through cleaner information hierarchy.',
      'Created portfolio-ready app concepts with AI-assisted flows.',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Resume Editor')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Professional Summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          const Text(
            'Flutter developer focused on responsive apps, clean architecture, and practical product delivery.',
          ),
          const SizedBox(height: 24),
          const Text('Achievements', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          for (final item in achievements)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(item),
            ),
        ],
      ),
    );
  }
}
