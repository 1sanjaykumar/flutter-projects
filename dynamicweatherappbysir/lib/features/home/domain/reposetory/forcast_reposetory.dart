import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/weather_forcast_entity.dart';

abstract class ForecastReposetory{
  Future<Either<Failure, List<CurrentForecastEntity>>> getWeatherForecast(String lat, String lon, String appId,);
}