import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E7490),
          primary: const Color(0xFF0E7490),
          secondary: const Color(0xFFF97316),
        ),
        useMaterial3: true,
        fontFamily: 'Plus Jakarta Sans',
      ),
      home: const HomeScreen(),
    );
  }
}
