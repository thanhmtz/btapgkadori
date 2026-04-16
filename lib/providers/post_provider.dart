import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class PostProvider with ChangeNotifier {
  List<Post> posts = [];
  List<Post> favorites = [];
  bool isLoading = false;

  final ApiService api = ApiService();

  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      notifyListeners();

      posts = await api.fetchPosts();
    } catch (e) {
      throw e;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void toggleFavorite(Post post) {
    if (favorites.contains(post)) {
      favorites.remove(post);
    } else {
      favorites.add(post);
    }
    notifyListeners();
  }

  List<Post> search(String keyword) {
    return posts
        .where((p) => p.title.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }
}