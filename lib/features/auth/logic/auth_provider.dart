import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';
import '../data/models/user_model.dart';
import '../../employee/logic/employee_dashboard_provider.dart';
import '../../employee/logic/employee_profile_provider.dart';
import '../../manager/logic/profile_provider.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  String? token;
  UserModel? user;
  Map<String, dynamic>? rawUserData;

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
    errorMessage = null;
    notifyListeners();

    try {
      final res = await ApiClient.post("/auth/login", {
        "username": username,
        "password": password,
      });

      isLoading = false;
      notifyListeners();

      if (res == null || res["status"] != "success") {
        errorMessage = res?["message"] ?? "Invalid username or password";
        return false;
      }

      final data = res["data"];
      if (data == null) {
        errorMessage = "No user data received";
        return false;
      }

      token = data["token"];
      if (token == null) {
        errorMessage = "Identity token missing";
        return false;
      }

      rawUserData = data;
      user = UserModel.fromJson(data);

      return true;
    } catch (e) {
      isLoading = false;
      errorMessage = e
          .toString()
          .replaceAll(RegExp(r'Exception: API Error \d+: '), '')
          .replaceAll(RegExp(r'API Error \d+: '), '')
          .replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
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
