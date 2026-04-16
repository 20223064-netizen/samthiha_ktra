import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';

class NewsProvider extends ChangeNotifier {
  final NewsService _service = NewsService();

  List<News> _newsList = [];
  List<News> get newsList => _newsList;

  List<News> _favorites = [];
  List<News> get favorites => _favorites;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> loadNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _newsList = await _service.getNews();
    } catch (e) {
      _errorMessage = e.toString();
      _newsList = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleFavorite(News news) {
    if (_favorites.any((n) => n.id == news.id)) {
      _favorites.removeWhere((n) => n.id == news.id);
    } else {
      _favorites.add(news);
    }
    notifyListeners();
  }

  bool isFavorite(News news) {
    return _favorites.any((n) => n.id == news.id);
  }
}