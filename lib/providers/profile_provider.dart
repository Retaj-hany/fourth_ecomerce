import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProfile {
  final String name;
  final String email;

  new({required this.name, required this.email});
}

class ProfileProvider extends ChangeNotifier {
  UserProfile? user;
  Future<void> getProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? email = await prefs.getString("email");
    String? name = await prefs.getString("name");
    user = UserProfile(name: name ?? "", email: email ?? "");
    notifyListeners();
  }
}
