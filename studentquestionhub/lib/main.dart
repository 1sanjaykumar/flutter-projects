// lib/main.dart
import 'package:flutter/material.dart';
import 'package:studentquestionhub/screen/screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase initialization is no longer needed for a purely front-end model
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Question Hub',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const QuestionListScreen(), // ऐप की शुरुआती स्क्रीन
    );
  }
}
