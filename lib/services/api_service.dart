import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  // Use 10.0.2.2 for Android Emulator, localhost for iOS Simulator
  final String baseUrl = Platform.isAndroid
      ? 'http://192.168.29.56:4500/api/nyaya'
      : 'http://localhost:4500/api/nyaya';

  Future<Map<String, dynamic>> login(String email, String password) async {
    print("Email: $email, Password: $password"); // Debug print
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print(response);
      throw Exception('Login Failed: ${response.body}');
    }
  }

  Future<List<dynamic>> fetchTasks(String caseId, String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/tasks/$caseId'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load tasks');
    }
  }

  Future<void> uploadFile(String caseId, File file, String token) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/upload'));
    request.headers['Authorization'] = 'Bearer $token';
    request.fields['case_id'] = caseId;
    request.fields['declaration'] = 'true';
    request.files.add(await http.MultipartFile.fromPath('file', file.path));

    var response = await request.send();
    if (response.statusCode != 201) {
      throw Exception('Upload Failed');
    }
  }

  Future<List<dynamic>> fetchCases(String token) async {
    final response = await http.get(
      Uri.parse('$baseUrl/cases'),
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load cases');
    }
  }
}
