import 'package:flutter/material.dart';

class ResumeFlowController extends ChangeNotifier {
  int matchScore = 92;
  String selectedTemplate = 'Modern Edge';

  void chooseTemplate(String template) {
    selectedTemplate = template;
    notifyListeners();
  }
}
