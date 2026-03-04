import 'package:equatable/equatable.dart';

import '../../../domain/entities/weather_forcast_entity.dart';


sealed class ForecastState extends Equatable{
  const ForecastState();
  @override
  List<Object> get props => [];
}

class ForecastInitial extends ForecastState {}
class ForecastLoading extends ForecastState{}

class ForecastSuccess extends ForecastState{
  final List<CurrentForecastEntity> forecastEntity;
  const ForecastSuccess({required this.forecastEntity});
  @override
  List<Object> get props => [ForecastEntity];
}

class ForecastError extends ForecastState{
  final int statusCode;
  final String message;
  const ForecastError({required this.statusCode,required this.message});
  @override
  List<Object> get props => [statusCode,message];

}