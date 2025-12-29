import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';

class AttendanceProvider extends ChangeNotifier {
  bool loading = false;
  String? errorMessage;
  List<dynamic> records = [];

  Future<List<dynamic>> fetchAttendanceRecords(
    int empId, {
    String? token,
  }) async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await ApiClient.get(
        "/attendance?employee_id=$empId",
        token: token,
      );

      loading = false;

      if (res != null && res["status"] == "success") {
        final data = res["data"];
        if (data is Map && data.containsKey("records")) {
          records = data["records"] ?? [];
        } else {
          records = [];
        }
      } else {
        records = [];
        errorMessage = res?["message"] ?? "Failed to load records";
      }
    } catch (e) {
      loading = false;
      records = [];
      final msg = e.toString();
      if (msg.contains("500")) {
        errorMessage =
            "Server Error: The backend is unable to process your attendance records at this time. Please contact support.";
      } else {
        errorMessage = msg
            .replaceAll(RegExp(r'Exception: API Error \d+: '), '')
            .replaceAll(RegExp(r'API Error \d+: '), '')
            .replaceAll('Exception: ', '');
      }
      debugPrint("Records load failed: $errorMessage");
    }

    notifyListeners();
    return records;
  }

  Future<bool> markAttendance({
    required int empId,
    required String action,
    required double lat,
    required double lng,
    String? token,
  }) async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await ApiClient.post("/attendance/mark", {
        "employee_id": empId,
        "action": action,
        "latitude": lat,
        "longitude": lng,
      }, token: token);

      loading = false;

      if (res != null && res["status"] == "success") {
        notifyListeners();
        return true;
      } else {
        errorMessage = res?["message"] ?? "Failed to mark attendance";
        notifyListeners();
        return false;
      }
    } catch (e) {
      loading = false;
      errorMessage = e
          .toString()
          .replaceAll(RegExp(r'Exception: API Error \d+: '), '')
          .replaceAll(RegExp(r'API Error \d+: '), '')
          .replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> submitOTRequest({
    required int empId,
    required String date,
    required int typeId,
    required double quantity,
    required String notes,
    String? token,
  }) async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await ApiClient.post("/ot/request", {
        "employee_id": empId,
        "ot_date": date,
        "ot_type_id": typeId,
        "quantity": quantity,
        "notes": notes,
      }, token: token);

      loading = false;
      if (res != null && res["status"] == "success") {
        notifyListeners();
        return true;
      } else {
        errorMessage = res?["message"] ?? "Failed to submit request";
        notifyListeners();
        return false;
      }
    } catch (e) {
      loading = false;
      errorMessage = e
          .toString()
          .replaceAll(RegExp(r'Exception: API Error \d+: '), '')
          .replaceAll(RegExp(r'API Error \d+: '), '')
          .replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> markOT({
    required int empId,
    required String date,
    required int typeId,
    required double quantity,
    required String notes,
    String? inTime,
    String? outTime,
    String? token,
  }) async {
    loading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // Following the user provided structure
      final res = await ApiClient.post("/ot/request", {
        "employee_id": empId,
        "ot_date": date,
        "ot_type_id": typeId,
        "quantity": quantity,
        "notes": notes,
        if (inTime != null) "in_time": inTime,
        if (outTime != null) "out_time": outTime,
      }, token: token);

      loading = false;
      if (res != null && res["status"] == "success") {
        notifyListeners();
        return true;
      } else {
        errorMessage = res?["message"] ?? "Failed to mark OT";
        notifyListeners();
        return false;
      }
    } catch (e) {
      loading = false;
      errorMessage = e
          .toString()
          .replaceAll(RegExp(r'Exception: API Error \d+: '), '')
          .replaceAll(RegExp(r'API Error \d+: '), '')
          .replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}
