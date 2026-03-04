import 'dart:convert';
import 'dart:core';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:demo_news_android/core/constants/api_constants.dart';
import 'package:demo_news_android/core/error/app_exceptions.dart';
import 'package:demo_news_android/core/error/app_failures.dart';
import 'package:demo_news_android/features/news/data/models/article_model.dart';
import 'package:http/http.dart' as http;

abstract class NewsRemoteDataSource {
  Future<List<ArticleModel>> getNews(String query, String apiKey);
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final http.Client client;
  NewsRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ArticleModel>> getNews(
    String query,
    String apiKey,
  ) async {
    try {
      final response = await client.get(
        Uri.parse(
          '${ApiConstants.getNews}?q=tesla&from=2025-06-02&sortBy=publishedAt&apiKey=$apiKey',
        ),
        headers: {'Content-Type': 'application/x-www-from-urlencoded'},
      );
      log(
        'Post {${ApiConstants.getNews}?q=tesla&from=2025-06-02&sortBy=publishedAt&apiKey=$apiKey}',
      );
      log(
        'Request Headers ${json.encode({'Content-Type': 'appliaction/x-www-from-urlencoded'})}',
      );
      log('Response Status Code ${response.statusCode}');
      log('Response Body ${response.body}');
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        if (data.containsKey('articles')) {
          final List<dynamic> articles = data['articles'];
          return articles.map((json) => ArticleModel.fromJson(json)).toList();
        } else {
          throw ServerException(
            message: 'No article found',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw NetworkException(
          message: 'No internet connection',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      log(e.toString());
      throw ServerException(message: 'Unexpected Error', statusCode: 500);
    }
    // TODO: implement getNews
    throw UnimplementedError();
  }
}
