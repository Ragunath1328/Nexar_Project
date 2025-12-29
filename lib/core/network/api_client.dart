import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = "https://nexar.noltrion.com/api";

  // --------------------------------------------------
  // HEADERS
  // --------------------------------------------------
  static Map<String, String> _getHeaders(String? token) {
    String authValue = "";
    if (token != null && token.isNotEmpty && token != "null") {
      final t = token.trim();
      authValue = t.startsWith("Bearer ") ? t : "Bearer $t";
    }

    return {
      "Authorization": authValue,
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
  }

  // --------------------------------------------------
  // POST
  // --------------------------------------------------
  static Future<dynamic> post(
    String endpoint,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    final url = Uri.parse(baseUrl + endpoint);
    final headers = _getHeaders(token);

    debugPrint("➡️ POST $url");
    debugPrint("➡️ HEADERS: $headers");
    debugPrint("➡️ BODY: $body");

    try {
      final response = await http.post(
        url,
        headers: headers,
        body: jsonEncode(body),
      );

      return _processResponse(response);
    } on SocketException {
      throw Exception("No Internet connection");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (e) {
      debugPrint("❌ POST ERROR: $e");
      rethrow;
    }
  }

  // --------------------------------------------------
  // GET
  // --------------------------------------------------
  static Future<dynamic> get(String endpoint, {String? token}) async {
    final url = Uri.parse(baseUrl + endpoint);
    final headers = _getHeaders(token);

    debugPrint("➡️ GET $url");
    debugPrint("➡️ HEADERS: $headers");

    try {
      final response = await http.get(url, headers: headers);
      return _processResponse(response);
    } on SocketException {
      throw Exception("No Internet connection");
    } on FormatException {
      throw Exception("Invalid response format");
    } catch (e) {
      debugPrint("❌ GET ERROR: $e");
      rethrow;
    }
  }

  // --------------------------------------------------
  // RESPONSE HANDLER
  // --------------------------------------------------
  static dynamic _processResponse(http.Response response) {
    debugPrint("⬅️ STATUS: ${response.statusCode}");
    debugPrint("⬅️ RESPONSE: ${response.body}");

    if (response.body.isEmpty) {
      throw Exception("Empty response from server");
    }

    final decoded = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    final message = decoded is Map && decoded.containsKey("message")
        ? decoded["message"]
        : "Server error";

    throw Exception("API Error ${response.statusCode}: $message");
  }
}
