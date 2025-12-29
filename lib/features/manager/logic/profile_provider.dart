import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';

class ProfileProvider extends ChangeNotifier {
  bool loading = false;
  String? token;
  Map<String, dynamic> profile = {};

  void setToken(String t) {
    token = t;
    notifyListeners();
  }

  void setProfile(Map<String, dynamic> data) {
    profile = data;
    notifyListeners();
  }

  Future<void> loadManagerProfile() async {
    if (token == null) return;

    loading = true;
    notifyListeners();

    try {
      final res = await ApiClient.get("/user/profile", token: token);
      if (res != null && res["status"] == "success") {
        profile = res["data"] ?? {};
      }
    } catch (e) {
      debugPrint("❌ Manager loadManagerProfile failed: $e");
      // Fallback data is usually already set from login
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // 🔥 FIX: clear() WAS MISSING
  void clear() {
    profile = {};
    loading = false;
    token = null;
    notifyListeners();
  }
}
