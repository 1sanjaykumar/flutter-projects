import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final PrefServices _prefServices = PrefServices();
  final _usernameController = TextEditingController();
  var isDarkMode = false;
  void _saveSetting() {
    final username = _usernameController.text;
    final isDark = isDarkMode;
    _prefServices.saveSetting(username, isDark);
    print("setting saved!");
  }

  Future<void> _loadSetting()async {
    final setting = await _prefServices.loadSetting();
    setState((){
      _usernameController.text = setting['username'];
      isDarkMode = setting['isDarkMode'];
    });
    print("setting loaded!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Setting Screen")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 30),
            SwitchListTile(
              title: Text("Dark Mode"),
              value: isDarkMode,
              onChanged: (newValue) {
                isDarkMode = newValue;
                setState(() {});
              },
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _saveSetting, child: Text("Save Setting")),
                ElevatedButton(onPressed: _loadSetting, child: Text("Load Setting"))
              ],
            )
          ],
        ),
      ),
    );
  }
}

class PrefServices {
  Future<void> saveSetting(String username, bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    await prefs.setBool('isDarkMode', isDarkMode);
  }

  Future<Map<String, dynamic>> loadSetting() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username');
    final isDarkMode = prefs.getBool('isDarkMode');
    return {'username': username, 'isDarkMode': isDarkMode};
  }
}
