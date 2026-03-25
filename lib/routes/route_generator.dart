import 'package:flutter/material.dart';

import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/signup_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../screens/editor_screen.dart';
import '../screens/preview_screen.dart';
import '../screens/score_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case AppRoutes.editor:
        return MaterialPageRoute(builder: (_) => const EditorScreen());
      case AppRoutes.score:
        return MaterialPageRoute(builder: (_) => const ScoreScreen());
      case AppRoutes.preview:
        return MaterialPageRoute(builder: (_) => const PreviewScreen());
      case AppRoutes.home:
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
