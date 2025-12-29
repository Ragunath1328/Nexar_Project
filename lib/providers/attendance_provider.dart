import 'package:flutter/material.dart';
import '../api/attendance_api.dart';

class AttendanceProvider extends ChangeNotifier {
  final AttendanceApi _api = AttendanceApi();

  bool loading = false;
  List<dynamic> records = [];

  Future<bool> markAttendance(
    int empId,
    String action,
    double lat,
    double lng,
  ) async {
    loading = true;
    notifyListeners();

    final res = await _api.markAttendance(empId, action, lat, lng);

    loading = false;
    notifyListeners();

    return res != null && res["status"] == "success";
  }

  Future<bool> markOT(
    int empId,
    String type,
    String inT,
    String outT,
    double lat,
    double lng,
    String notes,
  ) async {
    final res = await _api.markOT({
      "employee_id": empId,
      "ot_type": type,
      "in_time": inT,
      "out_time": outT,
      "latitude": lat,
      "longitude": lng,
      "notes": notes,
    });

    return res != null && res["status"] == "success";
  }

  Future<List<dynamic>> fetchAttendanceRecords(int empId) async {
    final res = await _api.fetchRecords(empId);

    records = res?["data"]?["records"] ?? [];
    notifyListeners();
    return records;
  }
}
