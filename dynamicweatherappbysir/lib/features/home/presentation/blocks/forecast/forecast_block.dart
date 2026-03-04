import 'package:dynamicweatherappbysir/features/home/domain/usecases/forcast_weather_usecase.dart';
import 'package:dynamicweatherappbysir/features/home/presentation/blocks/weather/weather_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/weather_forcast_entity.dart';
import 'forecast_event.dart';
import 'forecast_state.dart';

class ForecastBloc extends Bloc<ForecastEvent, ForecastState> {
  // final: This means once a WeatherEntity object is created, you cannot change its properties. You can't do myWeatherEntity.id = 5;.
  final ForecastUseCase weatherUseCase;

  ForecastBloc({required this.weatherUseCase}) : super(ForecastInitial()) {
    on<ForecastDataEvent>((event, emit) async {
      emit(ForecastLoading());
      final failureOrBasics = await weatherUseCase(
        ForecastParams(lat: event.lat, lon: event.lon, appId: event.appId),
      );
      failureOrBasics.fold(
        (failure) => emit(
          ForecastError(
            statusCode: failure.statusCode,
            message: failure.message,
          ),
        ),
        (CurrentForecastEntity) => emit(ForecastSuccess(forecastEntity: CurrentForecastEntity)),
      );
    });
  }
}
