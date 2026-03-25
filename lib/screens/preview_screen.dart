import 'package:flutter/material.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resume Preview')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Snehal Chauhan', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text('Flutter Developer'),
              SizedBox(height: 20),
              Divider(height: 1),
              SizedBox(height: 20),
              Text('Summary', style: TextStyle(fontWeight: FontWeight.w800)),
              SizedBox(height: 8),
              Text('Flutter developer focused on responsive apps, clean architecture, and practical product delivery.'),
              SizedBox(height: 22),
              Text('Experience Highlights', style: TextStyle(fontWeight: FontWeight.w800)),
              SizedBox(height: 10),
              Text('• Built reusable UI systems that improved delivery speed across multiple app screens.'),
              SizedBox(height: 6),
              Text('• Designed product-facing portfolio apps with stronger information hierarchy and clearer user flows.'),
              SizedBox(height: 22),
              Text('Core Skills', style: TextStyle(fontWeight: FontWeight.w800)),
              SizedBox(height: 10),
              Text('Flutter, Dart, Firebase, REST APIs, UI Systems, Git'),
            ],
          ),
        ),
      ),
    );
  }
}
