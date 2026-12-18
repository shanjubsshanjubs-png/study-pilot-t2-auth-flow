import 'package:flutter/material.dart';

import '../core/models/task_item.dart';
import '../features/auth/register_screen.dart';
import '../features/tasks/task_detail_screen.dart';
import 'auth_gate.dart';

/// Central place for every route name in the app.
class AppRoutes {
  AppRoutes._();

  static const String register = '/register';
  static const String taskDetail = '/task-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case register:
        return MaterialPageRoute<void>(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );
      case taskDetail:
        final task = settings.arguments as TaskItem;
        return MaterialPageRoute<void>(
          builder: (_) => TaskDetailScreen(task: task),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const AuthGate(),
          settings: settings,
        );
    }
  }
}
