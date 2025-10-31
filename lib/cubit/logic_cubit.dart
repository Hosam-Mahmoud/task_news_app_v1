import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/model/article_model.dart';
import 'package:news_app/network/api.dart';
import 'package:news_app/cubit/state_cubit.dart';

class NewsCubit extends Cubit<StateNewsCubit> {
  NewsCubit() : super(NewsInitial());

 
  List<ModelArticles> articles = [];


  Future<void> getNews() async {
    emit(NewsLoading()); 

    try {
      
      articles = await ApiServices().fetchArticles();

      emit(NewsLoaded(articles)); 
    } catch (e) {
      emit(NewsError('error')); 
    }
  }
}


