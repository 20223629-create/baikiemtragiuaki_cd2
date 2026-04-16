import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lắng nghe danh sách favorites từ Provider
    final favorites = context.watch<NewsProvider>().favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("Bài Viết Yêu Thích")),
      body: favorites.isEmpty
          ? const Center(child: Text("Bạn chưa có bài viết yêu thích nào."))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final item = favorites[index];
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
            ),
            title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: const Text("Nhấn để xem lại"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailScreen(article: item))
            ),
          );
        },
      ),
    );
  }
}