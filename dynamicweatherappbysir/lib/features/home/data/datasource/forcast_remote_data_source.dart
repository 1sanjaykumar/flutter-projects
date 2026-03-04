import 'dart:convert';
import 'dart:developer';

import 'package:dynamicweatherappbysir/core/constants/api_constants.dart';
import 'package:dynamicweatherappbysir/core/error/app_exceptions.dart';
import 'package:dynamicweatherappbysir/features/home/domain/entities/weather_forcast_entity.dart';
import 'package:http/http.dart' as http;

import '../models/forcastmodels.dart';

abstract class ForecastRemoteDataSource {
  Future<List<ForecastModel>> getWeatherForecast(String lat, String lon, String appId);
}

 class ForecastRemoteDataSourceImpl implements ForecastRemoteDataSource {
  final http.Client client;
  ForecastRemoteDataSourceImpl({required this.client});

  @override
  Future<List<ForecastModel>> getWeatherForecast(
    String lat,
    String lon,
    String appId,
  ) async {
    // TODO: implement getWeatherForcast
    try {
      final response = await client.get(
        Uri.parse(
          "${ForcastConstants.getForcast}?q=sitka&&appid=$appId",
        ),
        headers: {'Content-type': 'application/x-www-form-urlencoded'},
      );
      log('POST ${ForcastConstants.getForcast}?q=sitka&&appid=$appId');
      log(
        'Request Headers: ${json.encode({'Content-Type': 'application/x-www-form-urlencoded'})}',
      );
      // log('Request Body: ${json.encode({'user_id': userId})}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('list')) {
          final List<dynamic> weatherData = responseBody['list'];
          return weatherData.map((json)=>ForecastModel.fromJson(json)).toList();
        } else {
          throw ServerException(
            message: responseBody['massage'] ?? 'failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw NetworkException(
          message: 'no internet connection',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      log(e.toString());
      throw ServerException(message: 'Unexpected error', statusCode: 500);
    }

    throw UnimplementedError();
  }
}
