import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v4';

  Future<Map<String, dynamic>> getFeed() async {
    final response = await http.get(Uri.parse('$baseUrl/feed'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception(
        'Eroare la încărcarea paginii Home: ${response.statusCode}',
      );
    }
  }

  Future<Map<String, dynamic>> getCourseDetails() async {
    final response = await http.get(Uri.parse('$baseUrl/feed/details'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('Eroare la încărcarea cursului: ${response.statusCode}');
    }
  }
}
