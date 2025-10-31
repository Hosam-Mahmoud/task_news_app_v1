class ModelArticles {
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;


  const ModelArticles({
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.urlToImage,

  });

  factory ModelArticles.fromJson(Map<String, dynamic> jsonData) {
    return ModelArticles(
      author: jsonData['author'] as String?,
      title: jsonData['title'] as String? ?? 'بدون عنوان',
      description: jsonData['description'] as String?,
      url: jsonData['url'] as String? ?? '',
      urlToImage: jsonData['urlToImage'] as String?,
   
    );
  }
}