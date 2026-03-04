import 'package:equatable/equatable.dart';
class CoordinatesEntity extends Equatable {
  // Without Equatable:
  /*final locationA = Coordinates(lon: 10.0, lat: 20.0);
  final locationB = Coordinates(lon: 10.0, lat: 20.0);

  print(locationA == locationB); // This would print FALSE! 👎*/
  // This is because Dart is comparing their location in memory, not their content. This is a huge problem for state management (like BLoC or Riverpod), which needs to know if data has actually changed before rebuilding the UI.
  //solution
  // When you extends Equatable, you are telling your class: "I want to be compared by my values, not by my memory address."
  final double lon;
  final double lat;

  const CoordinatesEntity({
    required this.lon,
    required this.lat,
  });

  @override
  List<Object?> get props => [lon, lat];
}

class WeatherEntity extends Equatable {
  final int id;
  final String main;
  final String description;
  final String icon;

  const WeatherEntity({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, main, description, icon];
}

class MainWeatherInfoEntity extends Equatable {
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int humidity;

  const MainWeatherInfoEntity({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.humidity,
  });

  @override
  List<Object?> get props => [temp, feelsLike, tempMin, tempMax, pressure, humidity];
}

class WindEntity extends Equatable {
  final double speed;
  final int deg;
  final double gust;

  const WindEntity({
    required this.speed,
    required this.deg,
    required this.gust,
  });

  @override
  List<Object?> get props => [speed, deg, gust];
}

class CloudsEntity extends Equatable {
  final int all;

  const CloudsEntity({required this.all});

  @override
  List<Object?> get props => [all];
}


class SysEntity extends Equatable {
  final String country;
  final int sunrise;
  final int sunset;

  const SysEntity({
    required this.country,
    required this.sunrise,
    required this.sunset,
  });

  @override
  List<Object?> get props => [country, sunrise, sunset];
}

class CurrentWeatherEntity extends Equatable {
  final CoordinatesEntity coord;
  final List<WeatherEntity> weather;
  final MainWeatherInfoEntity main;
  final int visibility;
  final WindEntity wind;
  final CloudsEntity clouds;
  final int dt;
  final SysEntity sys;
  final int timezone;
  final int id;
  final String name;

  const CurrentWeatherEntity({
    required this.coord,
    required this.weather,
    required this.main,
    required this.visibility,
    required this.wind,
    required this.clouds,
    required this.dt,
    required this.sys,
    required this.timezone,
    required this.id,
    required this.name,
  });

  @override
  List<Object?> get props => [
    coord,
    weather,
    main,
    visibility,
    wind,
    clouds,
    dt,
    sys,
    timezone,
    id,
    name,
  ];
}