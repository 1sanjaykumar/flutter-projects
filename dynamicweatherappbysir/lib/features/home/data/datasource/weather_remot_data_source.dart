import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/app_exceptions.dart';
import '../models/models.dart';

abstract class WeatherRemoteDataSource{
  Future<WeatherModel> getWeather(String lat, String long,String appId);
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource{
  final http.Client client;

  WeatherRemoteDataSourceImpl({required this.client});
  @override
  Future<WeatherModel> getWeather(String lat,String long ,String appId) async {
    try {
      final response = await client.get(
        Uri.parse("${ApiConstants.getWeather}?lat=$lat&lon=$lat&appid=$appId"),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        // body: {'user_id': userId},
      );

      log('POST ${ApiConstants.getWeather}?lat=$lat&lon=$lat&appid=$appId');
      log('Request Headers: ${json.encode({
        'Content-Type': 'application/x-www-form-urlencoded'
      })}');
      // log('Request Body: ${json.encode({'user_id': userId})}');
      log('Response Status: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        if (responseBody.containsKey('weather')) {
          return WeatherModel.fromJson(responseBody['weather'][0]);
        } else {
          throw ServerException(
            message: responseBody['message'] ?? 'Failed to fetch data',
            statusCode: response.statusCode,
          );
        }
      } else {
        throw ServerException(
          message: 'Failed to fetch user Details',
          statusCode: response.statusCode,
        );
      }
    } on http.ClientException {
      throw NetworkException(message: 'No internet connection', statusCode: 0);
    } catch (e) {
      log(e.toString());
      throw ServerException(
        message: 'Unexpected error occurred',
        statusCode: 500,
      );
    }
  }
}
