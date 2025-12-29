import 'package:flutter/material.dart';
import '../api/api_client.dart';
import '../models/user_model.dart';
import 'employee_dashboard_provider.dart';
import 'employee_profile_provider.dart';
import 'profile_provider.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  String? token;
  UserModel? user;

  EmployeeDashboardProvider? empDashboard;
  EmployeeProfileProvider? empProfile;
  ProfileProvider? managerProfile;

  void attachEmployeeDashboard(EmployeeDashboardProvider p) {
    empDashboard = p;
  }

  void attachEmployeeProfile(EmployeeProfileProvider p) {
    empProfile = p;
  }

  void attachManagerProfile(ProfileProvider p) {
    managerProfile = p;
  }

  // ================= LOGIN =================
  Future<bool> login(String username, String password) async {
    isLoading = true;
    notifyListeners();

    final res = await ApiClient.post("/auth/login", {
      "username": username,
      "password": password,
    });

    isLoading = false;
    notifyListeners();

    if (res == null || res["status"] != "success") return false;

    final data = res["data"];
    if (data == null) return false;

    token = data["token"];
    if (token == null) return false;

    user = UserModel.fromJson(data);

    return true;
  }

  // ================= LOGOUT =================
  void logout() {
    token = null;
    user = null;

    empDashboard?.clear();
    empProfile?.clear();
    managerProfile?.clear();

    notifyListeners();
  }
}
