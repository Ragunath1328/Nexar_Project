import '../../../core/network/api_client.dart';

class AuthRepository {
  Future<Map<String, dynamic>> login(String username, String password) async {
    return await ApiClient.post("/auth/login", {
      "username": username,
      "password": password,
    });
  }

  Future<Map<String, dynamic>> logout({String? token}) async {
    return await ApiClient.post("/auth/logout", {}, token: token);
  }
}
