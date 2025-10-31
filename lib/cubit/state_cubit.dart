import 'package:news_app/model/article_model.dart';

abstract class StateNewsCubit {}

class NewsInitial extends StateNewsCubit {}

class NewsLoading extends StateNewsCubit {}

class NewsLoaded extends StateNewsCubit {
  final List<ModelArticles> articles;
  NewsLoaded(this.articles);
}

class NewsError extends StateNewsCubit {
  final String error;
  NewsError(this.error);
}
