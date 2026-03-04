import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
// import '../screens/upload/upload_screen.dart';
import '../screens/pharmacy/pharmacy_screen.dart';
import '../screens/rider/rider_screen.dart';
import '../screens/admin/admin_screen.dart';
import '../screens/upload/upload_screen.dart';

class AppRoutes {
  static const login = "/login";
  static const register = "/register";
  static const home = "/home";
  static const upload = "/upload";
  static const pharmacy = "/pharmacy";
  static const rider = "/rider";
  static const admin = "/admin";

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    home: (context) => const HomeScreen(),
    upload: (context) => const UploadScreen(),
    pharmacy: (context) => const PharmacyScreen(),
    rider: (context) => const RiderScreen(),
    admin: (context) => const AdminScreen(),
  };
}
