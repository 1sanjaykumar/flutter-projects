import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/weatherentity.dart';

abstract class WeatherReposetory{
  Future<Either<Failure, WeatherEntity>> getWeather(String lat,String lon, String appId);
}



















