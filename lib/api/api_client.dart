import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = "https://nexar.noltrion.com/api";

  // ================= POST =================
  static Future<dynamic> post(
    String endpoint,
    Map body, {
    String? token,
  }) async {
    final url = Uri.parse(baseUrl + endpoint);

    final res = await http.post(
      url,
      headers: {
        "Authorization": token != null ? "Bearer $token" : "",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    return jsonDecode(res.body);
  }

  // ================= GET =================
  static Future<dynamic> get(String endpoint, {String? token}) async {
    final url = Uri.parse(baseUrl + endpoint);

    final res = await http.get(
      url,
      headers: {
        "Authorization": token != null ? "Bearer $token" : "",
        "Content-Type": "application/json",
      },
    );

    return jsonDecode(res.body);
  }

  // ================= GET WITH TOKEN =================
  static Future<dynamic> getWithToken(String endpoint, String token) async {
    final url = Uri.parse("$baseUrl$endpoint");

    final res = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    return jsonDecode(res.body);
  }
}
