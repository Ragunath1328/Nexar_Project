import 'api_client.dart';

class EmployeeTeamApi {
  // Get Team Members of employee
  Future<dynamic> getMyTeam(String token, int empId) async {
    return await ApiClient.getWithToken(
      "/employee/team?employee_id=$empId",
      token,
    );
  }
}
