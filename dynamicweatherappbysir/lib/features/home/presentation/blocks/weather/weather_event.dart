part of 'weather_bloc.dart';

// @immutable
// sealed class WeatherEvent {}

sealed class WeatherEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class WeatherDataEvent extends WeatherEvent{
  final String lat;
  final String lon;
  final String appId;
  WeatherDataEvent({required this.lat,required this.lon,required this.appId});
  @override
  List<Object> get props => [lat,lon,appId];
}
