import 'package:flutter/material.dart';

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      'Add measurable outcomes to the experience section.',
      'Use stronger action verbs for each bullet point.',
      'Align the top summary with the target job title.',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Resume Score')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              children: [
                Text('92%', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800)),
                SizedBox(height: 8),
                Text('Strong match for Flutter Developer roles'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (final tip in tips)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(tip),
            ),
        ],
      ),
    );
  }
}
