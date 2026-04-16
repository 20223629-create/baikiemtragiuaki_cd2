import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final Article article;
  const DetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();
    final isFav = provider.favorites.any((item) => item.id == article.id);

    return Scaffold(
      appBar: AppBar(title: const Text("Nội dung"), actions: [
        IconButton(
          icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red),
          onPressed: () => provider.toggleFavorite(article),
        )
      ]),
      body: SingleChildScrollView(
        child: Column(children: [
          Image.network(article.imageUrl, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(article.body * 10),
            ]),
          ),
        ]),
      ),
    );
  }
}