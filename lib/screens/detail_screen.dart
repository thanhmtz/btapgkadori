import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post_model.dart';
import '../providers/post_provider.dart';

class DetailScreen extends StatelessWidget {
  final Post post;

  DetailScreen({required this.post});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PostProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Detail")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(post.title, style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text(post.body),

            IconButton(
              icon: Icon(Icons.favorite),
              onPressed: () {
                provider.toggleFavorite(post);
              },
            )
          ],
        ),
      ),
    );
  }
}