import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';

class EmployeeTeamProvider extends ChangeNotifier {
  bool loading = false;
  List<dynamic> teamMembers = [];

  String? _token;
  int? _empId;

  // Getter for UI compatibility
  List<dynamic> get team => teamMembers;

  void setToken(String t) {
    _token = t;
  }

  void setEmployeeId(int id) {
    _empId = id;
  }

  // Alias for loadTeam to match UI
  Future<void> loadMyTeam() async {
    if (_token == null || _empId == null) return;
    await loadTeam(_token!, _empId!);
  }

  Future<void> loadTeam(String token, int empId) async {
    _token = token;
    _empId = empId;

    loading = true;
    notifyListeners();

    try {
      final res = await ApiClient.get(
        "/employee/team?employee_id=$empId",
        token: token,
      );

      loading = false;

      if (res != null && res["status"] == "success") {
        teamMembers = res["data"] ?? [];
      } else {
        teamMembers = [];
      }
    } catch (e) {
      debugPrint("Team load failed: $e");
      loading = false;
      teamMembers = [];
    }

    notifyListeners();
  }
}
