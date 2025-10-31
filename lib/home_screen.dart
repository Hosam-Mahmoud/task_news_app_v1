import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubit/logic_cubit.dart';
import 'package:news_app/cubit/state_cubit.dart';

class Home_Screen extends StatelessWidget {
  const Home_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '📰 News App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: BlocBuilder<NewsCubit, StateNewsCubit>(
        builder: (context, state) {
          // الحالة Loading
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // الحالة Loaded (البيانات وصلت)
          else if (state is NewsLoaded) {
            final articles = state.articles;

            // لو مفيش أخبار
            if (articles.isEmpty) {
              return const Center(child: Text('No news found.'));
            }

            // لو في أخبار بالفعل
            return ListView.builder(
              itemCount: articles.length,
              padding: const EdgeInsets.all(8.0),
              itemBuilder: (context, index) {
                final article = articles[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ListTile(
                    leading: article.urlToImage != null && article.urlToImage!.isNotEmpty
                        ? Image.network(
                            article.urlToImage!,
                            width: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.broken_image),
                          )
                        : const Icon(Icons.image_not_supported),

                    title: Text(
                      article.title ?? 'No title',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(
                      article.description ?? 'No description',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                );
              },
            );
          }

          // الحالة Error
          else if (state is NewsError) {
            return Center(
              child: Text('❌ Error: ${state.error}'),
            );
          }

          // الحالة الافتراضية (لو لسه محصلش حاجة)
          return const Center(
            child: Text('اضغط على التحديث أو انتظر التحميل...'),
          );
        },
      ),
    );
  }
}
