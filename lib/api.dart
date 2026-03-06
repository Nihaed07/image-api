import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:machine_api/models.dart';


class ApiService {
  static const String baseUrl = 'https://picsum.photos/v2/list';

  Future<List<ImageModel>> fetchImages() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => ImageModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load images: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching images: $e');
    }
  }
}