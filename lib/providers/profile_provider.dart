import 'package:flutter/material.dart';
import '../api/api_client.dart';

class ProfileProvider extends ChangeNotifier {
  bool loading = false;
  String? token;
  Map<String, dynamic> profile = {};

  void setToken(String t) {
    token = t;
  }

  Future<void> loadManagerProfile() async {
    if (token == null) return;

    loading = true;
    notifyListeners();

    final res = await ApiClient.get("/user/profile", token: token);

    loading = false;

    if (res != null && res["status"] == "success") {
      profile = res["data"];
    }

    notifyListeners();
  }

  // 🔥 FIX: clear() WAS MISSING
  void clear() {
    profile = {};
    loading = false;
    token = null;
    notifyListeners();
  }
}
