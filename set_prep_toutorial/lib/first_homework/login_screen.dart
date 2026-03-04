import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:set_prep_toutorial/first_homework/preferance_check.dart';
import 'package:set_prep_toutorial/first_homework/splash_screen.dart';

import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  static const path = '/';
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController _nameController = TextEditingController();
  TextEditingController _phoneNumberController = TextEditingController();
  TextEditingController _emailAddressController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  void sendData(){

    if(!formKey.currentState!.validate()){
      return;
    }

    final name = _nameController.text;
    final phone = _phoneNumberController.text;
    final email = _emailAddressController.text;
    PrefService service = PrefService();
    service.savePreferance(name,phone,email);
    context.go(HomeScreen.path);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Screen")),
      body: Form(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextFormField(
                validator: (value){
                  if(value!.isEmpty){
                    return "Enter Name";
                  }
                },
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "Enter Name",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _phoneNumberController,
                decoration: InputDecoration(
                  labelText: "Enter Phone Number",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _emailAddressController,
                decoration: InputDecoration(
                  labelText: "Enter Email Address",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 40),
            SizedBox(
              width: 150,
              child: ElevatedButton(
                onPressed: sendData,
                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: 20
                  ),
                ),
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all<Color>(Colors.green),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
