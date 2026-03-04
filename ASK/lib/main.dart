// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/topics_screen.dart';
import 'theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Question Finder',
      theme: AppTheme.themeData,
      home: const TopicsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}