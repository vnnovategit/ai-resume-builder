import 'package:flutter/material.dart';

import '../../../domain/entities/product.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> products = const [];

  void loadProducts() {
    products = const [
      Product(
        id: '1',
        title: 'Role Match Score',
        description: 'Measures how closely the resume aligns with a target Flutter or product role.',
      ),
      Product(
        id: '2',
        title: 'AI Rewrite Assistant',
        description: 'Rewrites summaries and achievements into sharper, outcome-focused language.',
      ),
      Product(
        id: '3',
        title: 'Document Preview Studio',
        description: 'Shows the final resume as a polished, recruiter-facing document layout.',
      ),
    ];
  }
}
