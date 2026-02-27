import 'dart:convert';
import 'package:http/http.dart' as http;
import '../errors/exceptions.dart';

class ApiClient {
  final http.Client client;

  ApiClient(this.client);

  Future<dynamic> get(String url) async {
    try {
      final response = await client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw ServerException(
            "Server Error: ${response.statusCode}");
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}