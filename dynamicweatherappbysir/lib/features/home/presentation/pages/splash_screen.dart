import 'dart:async';

import 'package:dynamicweatherappbysir/core/constants/media_constants.dart';
import 'package:dynamicweatherappbysir/features/home/presentation/pages/forecast_screen.dart';
import 'package:dynamicweatherappbysir/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), (){
      if(mounted){
        context.go(ForecastScreen.path);
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(AppMedia.imgSplash,fit: BoxFit.cover),
      ),
    );
  }
}
