import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Preferance extends StatefulWidget {
  const Preferance({super.key});

  @override
  State<Preferance> createState() => _PreferanceState();
}

class _PreferanceState extends State<Preferance> {
  TextEditingController _controller = TextEditingController();
  var isDarkMode = false;
  PrefService prefService = PrefService();

  void _saveSetting() {
    final username = _controller.text;
    final isDarkMod = isDarkMode;
    prefService.saveData(username, isDarkMod);
  }

  Future<void> _getSetting() async {
     final pref = await prefService.getData();
    _controller.text = pref['username'];
    isDarkMode = pref['isDarkMode'];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Preferance Capturer"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "username",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          SwitchListTile(
            title: Text("isDarkMode"),
            value: isDarkMode,
            onChanged: (newValue) {
              isDarkMode = newValue;
              setState(() {
                
              });
            },
            activeTrackColor: Colors.blue,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: _saveSetting,
                child: Text("Save Setting"),
              ),
              ElevatedButton(
                onPressed: _getSetting,
                child: Text("Get Setting"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class PrefService {
  Future<void> saveData(String username, bool isDarkMode) async {
    final pref = await SharedPreferences.getInstance();
   await pref.setBool('isDarkMode', isDarkMode);
    await pref.setString('username', username);
  }

  Future<Map<String, dynamic>> getData() async {
    final pref = await SharedPreferences.getInstance();
    final username = pref.getString('username');
    final isDark = pref.getBool('isDarkMode');
    return {'username': username, 'isDarkMode': isDark};
  }
}
