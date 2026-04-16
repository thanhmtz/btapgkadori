import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  Future<List<Post>> fetchPosts() async {
    final res = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"));

    if (res.statusCode == 200) {
      List data = json.decode(res.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("API lỗi");
    }
  }
}