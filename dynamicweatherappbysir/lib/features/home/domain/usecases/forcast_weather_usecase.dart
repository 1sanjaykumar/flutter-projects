import 'dart:core';

import 'package:dartz/dartz.dart';
import 'package:dynamicweatherappbysir/core/common/usecases/usecase.dart';
import 'package:dynamicweatherappbysir/features/home/domain/entities/weather_forcast_entity.dart';
import '../../../../core/error/app_failures.dart';
import '../reposetory/forcast_reposetory.dart';


class ForecastUseCase implements UseCase<List<CurrentForecastEntity>,ForecastParams>{
  final ForecastReposetory repository;
  ForecastUseCase({required this.repository});
  @override
  Future<Either<Failure,List<CurrentForecastEntity>>>call(ForecastParams params) async{
    return await repository.getWeatherForecast(params.lat,params.lon,params.appId);
}
}

class ForecastParams{
  String lat;
  String lon;
  String appId;

  ForecastParams({required this.lat, required this.lon,required this.appId});
}