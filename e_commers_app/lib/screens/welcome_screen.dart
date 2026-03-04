import 'dart:math';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/img.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 25,right: 10),
              child: TextButton(
                onPressed: () {},
                child: Text("Skip", style: TextStyle(color: Colors.white,fontSize: 15)),
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 16,
            right:16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    MyCustomButton(onPressed: (){},text: "Countinue with google",),
                  ],
                ),
                SizedBox(height: 30),

                MyCustomButton(icon: Icons.apple,onPressed: (){},text: "Countinue with apple",),
                SizedBox(height: 30),
                MyCustomButton(icon: Icons.email,onPressed: (){},text: "Countinue with Email",),
                SizedBox(height: 30),
                SizedBox(
                  width: 300,
                  child: Container(
                    child: Text("By tapping any of the button above you agree to offeree's terms of servies",style: TextStyle(color: Colors.white,),textAlign: TextAlign.center,),
                  ),
                ),
                SizedBox(height: 30,),

                SizedBox(
                  width: 300,
                  child: Container(
                    child: Text("Version 1.8.0",style: TextStyle(color: Colors.white,),textAlign: TextAlign.center,),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class MyCustomButton extends StatelessWidget {
  const MyCustomButton({super.key, this.icon, this.onPressed, required this.text});

  final IconData? icon;
  final void Function()? onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),

      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(80),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ElevatedButton(
            onPressed: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Icon(icon,color: Colors.white,),

                SizedBox(width: 10),

                Text(
                  text,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent, // Important for blur to show
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10)
                )
            ),
          ),
        ),
      ),
    );
  }
}

