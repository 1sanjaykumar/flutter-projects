import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_routes.dart';
import 'screens/upload/upload_screen.dart';

void main() {
  runApp(const MediDashApp());
}

class MediDashApp extends StatelessWidget {
  const MediDashApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediDash',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routes: AppRoutes.routes,
      home: const UploadScreen(),
    );
  }
}
