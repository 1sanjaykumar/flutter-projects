import '../../domain/entities/articles_entity.dart';

class SourceModel extends Source {
  SourceModel({super.id, required super.name});

  factory SourceModel.fromJson(Map<String, dynamic> json) {
    return SourceModel(id: json['id'], name: json['name']);
  }
}

class ArticleModel extends ArticlesEntity {
  ArticleModel({
    required super.authar,
    required super.title,
    required super.description,
    required super.url,
    required super.urlToImage,
    required super.published,
    required super.content,
  });
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      authar: json['authar'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      published: json['published'],
      content: json['content'],
    );
  }
}
