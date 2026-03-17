import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServices {
  static const base_url = 'https://cmsback.sampaarsh.cloud/';

  Future<http.Response> post(String endpoint, Map<String, dynamic> body) async {
    return await http.post(
      Uri.parse('$base_url$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
  }

  Future<http.Response> get(
    String endPoint, {
    Map<String, String>? headers,
  }) async {
    return await http.get(Uri.parse('$base_url$endPoint'), headers: headers!);
  }

  Future<http.Response> postAPI(
    String url, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: body,
      );

      return response;
    } catch (e) {
      throw Exception("POST API Error: $e");
    }
  }
}
