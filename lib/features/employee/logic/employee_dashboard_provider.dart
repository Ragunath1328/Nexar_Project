import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';

class EmployeeDashboardProvider extends ChangeNotifier {
  bool loading = false;

  // Dashboard fields expected by UI
  String todayStatus = "--";
  String? checkIn;
  String? checkOut;
  int pendingLeaves = 0;

  String recentPayslip = "--";
  String upcomingHoliday = "--";

  int leavesUsed = 0;
  int leavesAvailable = 0;

  List<dynamic> recentActivity = [];

  Map<String, dynamic> raw = {}; // raw API data

  // -------------------------------------------------------------
  // CLEAR (logout)
  // -------------------------------------------------------------
  void clear() {
    loading = false;

    todayStatus = "--";
    checkIn = null;
    checkOut = null;
    pendingLeaves = 0;

    recentPayslip = "--";
    upcomingHoliday = "--";

    leavesUsed = 0;
    leavesAvailable = 0;

    recentActivity = [];

    raw = {};

    notifyListeners();
  }

  // -------------------------------------------------------------
  // LOAD DASHBOARD API
  // -------------------------------------------------------------
  Future<void> loadEmployeeStats({
    required String token,
    required int empId,
  }) async {
    loading = true;
    notifyListeners();

    final res = await ApiClient.get("/employee/dashboard/$empId", token: token);

    loading = false;

    if (res != null && res["status"] == "success") {
      final d = res["data"];
      raw = d;

      // Mapping values from API → provider fields
      todayStatus = d["today_status"] ?? "--";
      checkIn = d["check_in"] ?? "--";
      checkOut = d["check_out"] ?? "--";
      pendingLeaves = d["pending_leaves"] ?? 0;

      recentPayslip = d["recent_payslip"] ?? "--";
      upcomingHoliday = d["upcoming_holiday"] ?? "--";

      leavesUsed = d["leaves_used"] ?? 0;
      leavesAvailable = d["leaves_available"] ?? 0;

      recentActivity = d["recent_activity"] ?? [];
    }

    notifyListeners();
  }
}
