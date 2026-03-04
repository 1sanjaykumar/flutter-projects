import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:set_prep_toutorial/first_homework/login_screen.dart';
import 'package:set_prep_toutorial/first_homework/preferance_check.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
   static const path = '/';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<bool> isData()async{
    SharedPreferences pref =await SharedPreferences.getInstance();
    final name = pref.getString('name');
    final phone = pref.getString('phone');
    final email= pref.getString('email');

    if(name==null || phone==null || email==null){
      print("true");
      return true;

    }else{
      print("true");
      return false;
    }
  }
@override
  void initState() {
   Timer(const Duration(seconds: 3),() async {
     if(await isData()){
       context.go(LoginScreen.path);
     }else{
       context.go(HomeScreen.path);
     }
   });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Splash Screen")),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.green

            ),
          ),
          Center(child: Text("Splash Screen", style: TextStyle(fontSize: 30))),
        ],
      ),
    );
  }
}
