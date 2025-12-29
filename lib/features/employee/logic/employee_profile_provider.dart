import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';

class EmployeeProfileProvider extends ChangeNotifier {
  bool loading = false;

  String? token;
  int? employeeId;

  Map<String, dynamic> profile = {};

  String get name {
    if (profile.isEmpty) return "Employee";
    return profile["full_name"] ??
        profile["name"] ??
        (profile["first_name"] != null
            ? "${profile["first_name"]} ${profile["last_name"] ?? ""}"
            : "Employee");
  }

  void saveToken(String t) {
    token = t;
    notifyListeners();
  }

  void setEmployeeId(int? id) {
    employeeId = id;
    notifyListeners();
  }

  void setProfile(Map<String, dynamic> data) {
    profile = data;
    notifyListeners();
  }

  Future<void> loadProfile() async {
    if (token == null) return;

    loading = true;
    notifyListeners();

    try {
      final res = await ApiClient.get("/user/profile", token: token!);
      if (res != null && res["status"] == "success") {
        profile = res["data"] ?? {};
      }
    } catch (e) {
      debugPrint("❌ Employee loadProfile failed: $e");
      // Keep existing profile data if we have it (e.g. from login)
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // 🔥 FIX ADDED — REQUIRED FOR LOGOUT
  void clear() {
    loading = false;
    token = null;
    employeeId = null;
    profile = {};
    notifyListeners();
  }
}
