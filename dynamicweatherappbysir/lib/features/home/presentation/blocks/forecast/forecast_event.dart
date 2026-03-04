
// @immutable
// sealed class WeatherEvent {}


import 'package:equatable/equatable.dart';

sealed class ForecastEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ForecastDataEvent extends ForecastEvent{
  final String lat;
  final String lon;
  final String appId;
  ForecastDataEvent({required this.lat,required this.lon,required this.appId});
  @override
  List<Object> get props => [lat,lon,appId];
}
