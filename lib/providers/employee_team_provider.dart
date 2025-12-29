import 'package:flutter/material.dart';
import '../api/employee_team_api.dart';

class EmployeeTeamProvider extends ChangeNotifier {
  final EmployeeTeamApi _api = EmployeeTeamApi();

  bool loading = false;
  String? token;
  int? employeeId;
  List<dynamic> team = [];

  void setToken(String t) {
    token = t;
  }

  void setEmployeeId(int id) {
    employeeId = id;
  }

  Future<void> loadMyTeam() async {
    if (token == null || employeeId == null) return;

    loading = true;
    notifyListeners();

    final res = await _api.getMyTeam(token!, employeeId!);

    loading = false;

    if (res != null && res["status"] == "success") {
      team = res["data"]["team"] ?? [];
    }

    notifyListeners();
  }
}
