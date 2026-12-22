
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'package:mobile/features/presentation/dashboard_screen.dart';

void main() {
  runApp(const NexisApp());
}

class NexisApp extends StatelessWidget {
  const NexisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NEXIS',
      theme: AppTheme.darkTheme,
      home: const DashboardScreen(),
    );
  }
}
