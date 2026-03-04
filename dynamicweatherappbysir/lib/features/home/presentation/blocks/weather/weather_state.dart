part of 'weather_bloc.dart';
//
// @immutable
// sealed class WeatherState {}
//
// final class WeatherInitial extends WeatherState {}

sealed class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object> get props => [];
}

class WeatherInitial extends WeatherState {}
class WeatherLoading extends WeatherState{}

class WeatherSuccess extends WeatherState{
  final WeatherEntity weatherEntity;
  const WeatherSuccess({required this.weatherEntity});
  @override
  List<Object> get props => [weatherEntity];
}

class WeatherError extends WeatherState{
  final int statusCode;
  final String message;
  const WeatherError({required this.statusCode,required this.message});
  @override
  List<Object> get props => [statusCode,message];

}