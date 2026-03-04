import 'package:dynamicweatherappbysir/features/home/presentation/blocks/forecast/forecast_block.dart';
import 'package:dynamicweatherappbysir/features/home/presentation/blocks/weather/weather_bloc.dart';
import 'package:get_it/get_it.dart';

import 'data/datasource/forcast_remote_data_source.dart';
import 'data/datasource/weather_remot_data_source.dart';
import 'data/reposetory/forecast_repository_impl.dart';
import 'data/reposetory/reposetoryIMPL.dart';
import 'domain/reposetory/forcast_reposetory.dart';
import 'domain/reposetory/weather_reposetory.dart';
import 'domain/usecases/forcast_weather_usecase.dart';
import 'domain/usecases/weather_use_case.dart';

final sl = GetIt.instance;

void initHome() {
  sl.registerLazySingleton<ForecastUseCase>(()=>ForecastUseCase(repository:sl()));
  sl.registerLazySingleton<ForecastReposetory>(()=>ForecastReposetoryImpl(forecastRemoteDataSource: sl.call()));
  sl.registerLazySingleton<ForecastRemoteDataSource>(()=>ForecastRemoteDataSourceImpl(client: sl.call()));
  sl.registerFactory(() => ForecastBloc(weatherUseCase: sl()));
  /// Home Use Cases Injection
  sl.registerLazySingleton<WeatherUseCase>(() => WeatherUseCase(repository: sl()));

  /// Home repository injection
  sl.registerLazySingleton<WeatherReposetory>(() => WeatherReposetoryImpl(weatherRemoteDataSource: sl.call()));

  /// Home data sources Injection
  sl.registerLazySingleton<WeatherRemoteDataSource>(() => WeatherRemoteDataSourceImpl(client: sl.call()));

  ///Home Bloc Injection
  sl.registerFactory(() => WeatherBloc(weatherUseCase: sl()));

}