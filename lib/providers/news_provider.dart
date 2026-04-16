import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/news_model.dart';

class NewsProvider with ChangeNotifier {
  List<Article> _allArticles = [];
  final List<Article> _favorites = [];
  String _searchQuery = "";
  bool _isLoading = false;
  String? _errorMessage; // Biến lưu thông báo lỗi

  List<Article> get articles {
    if (_searchQuery.isEmpty) return _allArticles;
    return _allArticles
        .where((a) => a.title.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage; // Getter lấy lỗi

  Future<void> fetchArticles() async {
    _isLoading = true;
    _errorMessage = null; // Xóa lỗi cũ trước khi tải mới
    notifyListeners();

    try {
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'))
          .timeout(const Duration(seconds: 10)); // Giới hạn thời gian chờ 10 giây

      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        _allArticles = data.map((item) => Article.fromJson(item)).toList();
      } else {
        _errorMessage = "Lỗi máy chủ: ${response.statusCode}";
      }
    } catch (e) {
      // Xử lý lỗi mất mạng hoặc API không phản hồi (Yêu cầu UX)
      _errorMessage = "Không có kết nối mạng hoặc API lỗi!";
    }

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFavorite(Article article) {
    final isExist = _favorites.any((item) => item.id == article.id);
    if (isExist) {
      _favorites.removeWhere((item) => item.id == article.id);
    } else {
      _favorites.add(article);
    }
    notifyListeners();
  }
}