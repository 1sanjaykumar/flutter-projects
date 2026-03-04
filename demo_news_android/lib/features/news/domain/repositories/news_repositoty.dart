import 'package:dartz/dartz.dart';
import 'package:demo_news_android/core/error/app_failures.dart';
import 'package:demo_news_android/features/news/domain/entities/articles_entity.dart';

abstract class NewsReposetory {
  Future<Either<Failure, List<ArticlesEntity>>> getNews(String query,String apiKey);
}
