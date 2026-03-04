import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_pref_tutorial/screens/authentication/loginscreen.dart';
import 'package:shared_pref_tutorial/screens/authentication/signupscreen.dart';
import 'package:shared_pref_tutorial/screens/home_screen.dart';
import 'package:shared_pref_tutorial/screens/authentication.dart';
import 'package:shared_pref_tutorial/screens/splash_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  routes: [

    GoRoute(path: '/', builder: (context, state) => SplashScreen()),

    GoRoute(path: LoginScreen.path, builder: (context, state) => LoginScreen()),

    GoRoute(path: SignupScreen.path, builder: (context, state) => SignupScreen()),

    GoRoute(path: HomeScreen.path, builder: (context, state) => HomeScreen()),
  ],
);
