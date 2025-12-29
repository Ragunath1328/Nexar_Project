import 'api_client.dart';

class AttendanceApi {
  Future<dynamic> markAttendance(
    int empId,
    String action,
    double lat,
    double lng,
  ) async {
    return await ApiClient.post("/attendance/mark", {
      "employee_id": empId,
      "action": action,
      "latitude": lat,
      "longitude": lng,
    });
  }

  Future<dynamic> markOT(Map<String, dynamic> body) async {
    return await ApiClient.post("/ot/request", body);
  }

  Future<dynamic> fetchRecords(int empId) async {
    return await ApiClient.get("/attendance?employee_id=$empId");
  }
}
