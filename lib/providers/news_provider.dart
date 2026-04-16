import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsProvider with ChangeNotifier {
  List<dynamic> _news = [];
  List<dynamic> _favorites = [];
  bool _isLoading = false;

  List<dynamic> get news => _news;
  List<dynamic> get favorites => _favorites;
  bool get isLoading => _isLoading;

  Future<void> fetchNews() async {
    _isLoading = true;
    notifyListeners();

    try {
      final res = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
      );

      if (res.statusCode == 200) {
        _news = json.decode(res.body);
      }
    } catch (e) {
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }

  void addFavorite(dynamic item) {
    if (!_favorites.any((e) => e['id'] == item['id'])) {
      _favorites.add(item);
      notifyListeners();
    }
  }

  void removeFavorite(dynamic item) {
    _favorites.removeWhere((e) => e['id'] == item['id']);
    notifyListeners();
  }

  bool isFavorite(dynamic item) {
    return _favorites.any((e) => e['id'] == item['id']);
  }
}