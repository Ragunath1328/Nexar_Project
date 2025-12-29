import 'api_client.dart';

class EmployeeApi {
  // Fetch logged-in user's profile
  Future<dynamic> getMyProfile(String token) async {
    return await ApiClient.get("/user/profile", token: token);
  }

  // Fetch specific employee details
  Future<dynamic> getEmployeeById(int empId, String token) async {
    return await ApiClient.get("/employees/$empId", token: token);
  }
}
