import 'package:flutter/material.dart';
import 'package:flutter_news_apps/services/new_services.dart';
import 'package:flutter_news_apps/widgets/lista_noticias.dart';
import 'package:provider/provider.dart';

class Tab2Page extends StatefulWidget {
  const Tab2Page({super.key});

  @override
  State<Tab2Page> createState() => _Tab2PageState();
}

class _Tab2PageState extends State<Tab2Page>
    with AutomaticKeepAliveClientMixin {
  final List<String> _categories = [
    "general",
    "sports",
    "technology",
    "health",
    "science"
  ];
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final newsService = Provider.of<NewsServices>(context);
    final headlines = newsService.headlines;

    return Scaffold(
      body: (headlines.isEmpty)
          ? const Center(child: CircularProgressIndicator())
          : ListaNoticias(headlines),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.refresh),
        onPressed: () {
          _currentIndex = (_currentIndex + 1) % _categories.length;
          newsService.setCategory(_categories[_currentIndex]);
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
