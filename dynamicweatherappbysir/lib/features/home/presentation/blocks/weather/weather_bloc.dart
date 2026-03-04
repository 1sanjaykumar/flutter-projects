import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/weatherentity.dart';
import '../../../domain/usecases/weather_use_case.dart';

part 'weather_event.dart';
part 'weather_state.dart';



class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  // final: This means once a WeatherEntity object is created, you cannot change its properties. You can't do myWeatherEntity.id = 5;.
  final WeatherUseCase weatherUseCase;
  WeatherBloc({required this.weatherUseCase,}):super(WeatherInitial()){
    on<WeatherDataEvent>((event, emit) async {
      emit(WeatherLoading());
      final failureOrBasics = await weatherUseCase(WeatherParams(lat:event.lat,lon:event.lon,appId:event.appId));
      failureOrBasics.fold(
              (failure) => emit(WeatherError(statusCode: failure.statusCode, message: failure.message)),
              (weatherEntity) => emit(WeatherSuccess(weatherEntity: weatherEntity)),
      );
  });
  }
}