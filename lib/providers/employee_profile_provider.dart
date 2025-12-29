import 'package:flutter/material.dart';
import '../api/api_client.dart';

class EmployeeProfileProvider extends ChangeNotifier {
  bool loading = false;

  String? token;
  int? employeeId;

  Map<String, dynamic> profile = {};

  void saveToken(String t) {
    token = t;
  }

  void setEmployeeId(int? id) {
    employeeId = id;
  }

  Future<void> loadProfile() async {
    if (token == null) return;

    loading = true;
    notifyListeners();

    final res = await ApiClient.getWithToken("/user/profile", token!);

    loading = false;

    if (res != null && res["status"] == "success") {
      profile = res["data"];
    } else {
      profile = {};
    }

    notifyListeners();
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
