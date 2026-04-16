import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Favorite")),

      body: provider.favorites.isEmpty
          ? Center(child: Text("Chưa có bài yêu thích"))
          : ListView.builder(
        itemCount: provider.favorites.length,
        itemBuilder: (_, i) {
          var item = provider.favorites[i];

          return ListTile(
            title: Text(item['title']),
            subtitle: Text(item['body']),
          );
        },
      ),
    );
  }
}