import '../../../core/network/api_client.dart';

class EmployeeTeamRepository {
  Future<dynamic> getMyTeam(String token, int employeeId) async {
    return await ApiClient.get(
      "/employee/team?employee_id=$employeeId",
      token: token,
    );
  }
}
