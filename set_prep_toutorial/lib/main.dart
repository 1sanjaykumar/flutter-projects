import 'package:flutter/material.dart';
import 'package:set_prep_toutorial/core/services/routes/app_router.dart';
import 'package:set_prep_toutorial/first_homework/home_screen.dart';
import 'package:set_prep_toutorial/first_homework/splash_screen.dart';

import 'first_homework/login_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),

    );

  }
}

