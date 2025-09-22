import 'package:flutter/material.dart';
import 'package:flutter_news_apps/models/news_models.dart';
import 'package:http/http.dart' as http;

final _URL_NEWS = 'https://newsapi.org/v2';
final _APIKEY = '492ef2dea0ee493a8cdda4abc0a3fab5';

class NewsServices with ChangeNotifier {
  String _category;
  List<Article> headlines = [];

  NewsServices(this._category) {
    getTopHeadlines();
  }

  void setCategory(String category) {
    _category = category;
    headlines = [];
    getTopHeadlines();
  }

  Future<void> getTopHeadlines() async {
    String stringUrl = '$_URL_NEWS/top-headlines?country=us&apiKey=$_APIKEY';
    if (_category.isNotEmpty) {
      stringUrl += '&category=$_category';
    }
    final url = Uri.parse(stringUrl);
    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        final newResponse = reqResListadoFromJson(resp.body);
        headlines.addAll(newResponse.articles);
        notifyListeners();
      } else {
        debugPrint('Error al cargar las noticias ${resp.statusCode}');
      }
    } catch (e) {
      debugPrint('Excepcion al cargar las noticias $e');
    }
  }
}
