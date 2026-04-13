import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static String baseUrl = "http://127.0.0.1:8000/api";

  static String token = "";

  // login
  static Future login(String email, String password) async {
    var response = await http.post(
      Uri.parse("$baseUrl/login"),
      body: {
        "email": email,
        "password": password,
      },
    );

    var data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      token = data['token'];
    }

    return data;
  }

  // get data from api
  static Future getData(String endpoint) async {
    var response = await http.get(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    return jsonDecode(response.body);
  }

  // post data to api
  static Future postData(String endpoint, Map body) async {
    var response = await http.post(
      Uri.parse("$baseUrl/$endpoint"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
      body: body,
    );

    return jsonDecode(response.body);
  }
}
