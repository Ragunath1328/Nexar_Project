import '../../../core/network/api_client.dart';

class ManagerRepository {
  Future<dynamic> getManagerProfile(String token) async {
    return await ApiClient.get("/user/profile", token: token);
  }
}
