import '../../../core/network/api_client.dart';

class EmployeeRepository {
  Future<dynamic> getMyProfile(String token) async {
    return await ApiClient.get("/user/profile", token: token);
  }

  Future<dynamic> getEmployeeById(int employeeId, String token) async {
    return await ApiClient.get("/employees/$employeeId", token: token);
  }
}
