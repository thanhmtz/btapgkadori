import 'package:flutter/material.dart';

class FavoriteProvider with ChangeNotifier {
  List<dynamic> _favorites = [];

  List<dynamic> get favorites => _favorites;

  void add(dynamic item) {
    if (!_favorites.contains(item)) {
      _favorites.add(item);
      notifyListeners();
    }
  }

  void remove(dynamic item) {
    _favorites.remove(item);
    notifyListeners();
  }
}