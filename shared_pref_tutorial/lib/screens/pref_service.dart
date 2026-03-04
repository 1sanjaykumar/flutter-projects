import 'package:shared_preferences/shared_preferences.dart';

class PrefService {
  void savePreferance(String name, String phone, String email) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    pref.setString("name", name);
    pref.setString("phone", phone);
    pref.setString("email", email);
    print("Data Saved");
  }

  Future<void> logout() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
    print("Data Cleared");

  }
}
