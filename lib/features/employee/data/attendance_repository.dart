import '../../../core/network/api_client.dart';

class AttendanceRepository {
  Future<dynamic> markAttendance({
    required int employeeId,
    required String action,
    required double latitude,
    required double longitude,
    String? token,
  }) async {
    return await ApiClient.post("/attendance/mark", {
      "employee_id": employeeId,
      "action": action,
      "latitude": latitude,
      "longitude": longitude,
    }, token: token);
  }

  Future<dynamic> markOT(Map<String, dynamic> body, {String? token}) async {
    return await ApiClient.post("/ot/request", body, token: token);
  }

  Future<dynamic> fetchRecords(int employeeId, {String? token}) async {
    return await ApiClient.get(
      "/attendance?employee_id=$employeeId",
      token: token,
    );
  }
}
