import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import '../widgets/news_item.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin yêu thích'),
        centerTitle: true,
      ),
      body: Consumer<NewsProvider>(
        builder: (context, provider, child) {
          final favList = provider.favorites;

          if (favList.isEmpty) {
            return const Center(
              child: Text(
                'Chưa có tin tức yêu thích nào!',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: favList.length,
            itemBuilder: (context, index) {
              final news = favList[index];
              return NewsItem(
                news: news,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailScreen(news: news)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}