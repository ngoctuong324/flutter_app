import 'package:flutter/material.dart';
import 'package:ui_web/widgets/app_drawer.dart';
import '../api/news_api.dart';
import '../model/news.dart';

class NewsListPage extends StatelessWidget {
  const NewsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text("Tin tức"),
        backgroundColor: Colors.orange,
      ),
      body: FutureBuilder<List<News>>(
        future: newsApi.fetchNews(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }

          final newsList = snapshot.data!;

          return ListView.builder(
            itemCount: newsList.length,
            itemBuilder: (context, index) {
              final item = newsList[index];

              return ListTile(
                leading: _buildThumbnail(item.urlToImage),
                title: Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  item.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  Navigator.pushNamed(context, "/newsDetail", arguments: item);
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildThumbnail(String url) {
    if (url.isEmpty) {
      return const Icon(Icons.image_not_supported, size: 60);
    }

    return Image.network(
      url,
      width: 80,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 60),
    );
  }
}
