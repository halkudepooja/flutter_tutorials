import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClientService {
  var url =
      "http://103.229.5.175/flutter_demo_to_client_sir/Common_Services.svc/GetUserProfile?Emp_PK=283";
  Future<void> getUserProfile() async {
    final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return decoded['GetUserProfileResult'];
    } else {
      throw Exception('API failed: ${response.statusCode}');
    }
  }
}
