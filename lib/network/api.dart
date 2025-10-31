import 'package:dio/dio.dart';
import 'package:news_app/model/article_model.dart';


class ApiServices{
  Dio dio = Dio();
  Future<List<ModelArticles>> fetchArticles() async {
    try {
      var response = await dio.get(
        'https://newsapi.org/v2/everything?q=bitcoin&apiKey=0793b931a79f487b842c8794f73c5277',
      );

      if (response.statusCode == 200) {
        List<dynamic> jsonList = response.data["articles"];
        List<ModelArticles> articles = [];

for (var articleJson in jsonList) {
  articles.add(ModelArticles.fromJson(articleJson));
}

        return articles;
      } else {
        print('statusCode=${response.statusCode}');
      }
    } catch (e) {
      print(' Erorr:$e');
    }
    return [];
  }
}