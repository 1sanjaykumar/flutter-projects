import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_pref_tutorial/screens/authentication.dart';
import 'package:shared_pref_tutorial/screens/pref_service.dart';

import 'authentication/loginscreen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const path ='/home';


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  void logout() async {

    PrefService prefService = PrefService();

    await prefService.logout();

    context.go(LoginScreen.path);


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HomeScreen"),actions: [IconButton(onPressed: logout, icon: Icon(Icons.logout))],),
      body: Container(child: Center(child: Text("Welcome",style: TextStyle(fontSize: 30),))),
    );
  }
}
