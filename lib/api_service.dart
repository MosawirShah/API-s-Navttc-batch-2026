import 'dart:convert';

import 'package:apis_01/post_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  //
  Future<List<PostModel>> getPostApi() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      List jsonData = jsonDecode(response.body.toString());

      return jsonData.map((mapObj) {
        return PostModel.fromJson(mapObj);
      }).toList();
    } else {
      throw Exception(
        "Failed to load posts with StatusCOde: ${response.statusCode}",
      );
    }
  }
}
