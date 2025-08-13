import 'package:http/http.dart' as http;
import 'dart:convert';

class NetworkService {
  final String apiUrl ;
  NetworkService(this.apiUrl);

  Future getApiData() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}