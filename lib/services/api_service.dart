import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  final http.Client _client;

  ApiService({http.Client? client})
      : _client = client ?? http.Client();

  Future<List<Map<String, dynamic>>> fetchPosts() async {
    try {
      final response = await _client
          .get(Uri.parse('$_baseUrl/posts'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> decodedData = jsonDecode(response.body);

        return decodedData
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }

      throw Exception(
  'API Error: Status Code ${response.statusCode}',
);
    } on http.ClientException {
      throw Exception('Network connection failed. Please try again.');
    } on FormatException {
      throw Exception('Invalid data received from API.');
    }
  }
}