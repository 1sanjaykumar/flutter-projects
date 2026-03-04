import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../entities/weatherentity.dart';
import '../reposetory/weather_reposetory.dart';

class WeatherUseCase implements UseCase<WeatherEntity, WeatherParams> {
  final WeatherReposetory repository;

  WeatherUseCase({required this.repository});

  @override
  Future<Either<Failure, WeatherEntity>> call(WeatherParams params) async {
    return await repository.getWeather(params.lat,params.lon,params.appId);
  }
}

class WeatherParams {
  final String lat;
  final String lon;
  final String appId;

  WeatherParams({required this.lat, required this.lon, required this.appId});
}