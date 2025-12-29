import 'api_client.dart';

class AuthApi {
  Future<Map<String, dynamic>> login(String username, String password) async {
    final res = await ApiClient.post("/auth/login", {
      "username": username,
      "password": password,
    });
    return res;
  }

  Future<Map<String, dynamic>> logout() async {
    return await ApiClient.post("/auth/logout", {});
  }
}
