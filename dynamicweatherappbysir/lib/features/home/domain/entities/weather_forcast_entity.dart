import 'package:equatable/equatable.dart';

/// This is your 'ForecastEntity', which is basically the 'weather' object inside each forecast item.
class ForecastEntity extends Equatable {
  final int id;
  final String main;
  final String description;
  final String icon;

  const ForecastEntity({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });

  /// Factory constructor to create a ForecastEntity from JSON
  factory ForecastEntity.fromJson(Map<String, dynamic> json) {
    return ForecastEntity(
      id: json['id'],
      main: json['main'],
      description: json['description'],
      icon: json['icon'],
    );
  }

  @override
  List<Object?> get props => [id, main, description, icon];
}

class CloudEntity extends Equatable {
  final int all;
  const CloudEntity({required this.all});

  /// Factory constructor to create a CloudEntity from JSON
  factory CloudEntity.fromJson(Map<String, dynamic> json) {
    return CloudEntity(all: json['all']);
  }

  @override
  List<Object?> get props => [all];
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

  /// Factory constructor to create a WindEntity from JSON
  factory WindEntity.fromJson(Map<String, dynamic> json) {
    return WindEntity(
      speed: (json['speed'] as num).toDouble(),
      deg: json['deg'],
      gust: (json['gust'] as num? ?? 0.0).toDouble(),
    );
  }

  @override
  List<Object?> get props => [speed, deg, gust];
}

class MainForecastInfoEntity extends Equatable {
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int seaLevel;
  final int grndLevel;
  final int humidity;
  final double tempKf;

  const MainForecastInfoEntity({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.seaLevel,
    required this.grndLevel,
    required this.humidity,
    required this.tempKf,
  });

  /// Factory constructor to create a MainForecastInfoEntity from JSON
  factory MainForecastInfoEntity.fromJson(Map<String, dynamic> json) {
    return MainForecastInfoEntity(
      temp: (json['temp'] as num).toDouble(),
      feelsLike: (json['feels_like'] as num).toDouble(),
      tempMin: (json['temp_min'] as num).toDouble(),
      tempMax: (json['temp_max'] as num).toDouble(),
      pressure: json['pressure'],
      seaLevel: json['sea_level'],
      grndLevel: json['grnd_level'],
      humidity: json['humidity'],
      tempKf: (json['temp_kf'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [
    temp, feelsLike, tempMin, tempMax, pressure, seaLevel, grndLevel, humidity, tempKf,
  ];
}

class SysForecastEntity extends Equatable {
  final String pod;

  const SysForecastEntity({required this.pod});

  /// Factory constructor to create a SysForecastEntity from JSON
  factory SysForecastEntity.fromJson(Map<String, dynamic> json) {
    return SysForecastEntity(pod: json['pod']);
  }

  @override
  List<Object?> get props => [pod];
}

class CurrentForecastEntity extends Equatable {
  final int dt;
  final MainForecastInfoEntity main;
  // NOTE: I've changed this from WeatherEntity to ForecastEntity to match the class you defined above.
  final List<ForecastEntity> weather;
  final CloudEntity clouds;
  final WindEntity wind;
  final int visibility;
  final double pop;
  final SysForecastEntity sys;
  final String dtTxt;

  const CurrentForecastEntity({
    required this.dt,
    required this.main,
    required this.weather,
    required this.clouds,
    required this.wind,
    required this.visibility,
    required this.pop,
    required this.sys,
    required this.dtTxt,
  });

  /// Factory constructor to create a CurrentForecastEntity from JSON
  factory CurrentForecastEntity.fromJson(Map<String, dynamic> json) {
    return CurrentForecastEntity(
      dt: json['dt'],
      main: MainForecastInfoEntity.fromJson(json['main']),
      weather: List<ForecastEntity>.from(
        json['weather'].map((item) => ForecastEntity.fromJson(item)),
      ),
      clouds: CloudEntity.fromJson(json['clouds']),
      wind: WindEntity.fromJson(json['wind']),
      visibility: json['visibility'],
      pop: (json['pop'] as num).toDouble(),
      sys: SysForecastEntity.fromJson(json['sys']),
      dtTxt: json['dt_txt'],
    );
  }

  @override
  List<Object?> get props => [dt, main, weather, clouds, wind, visibility, pop, sys, dtTxt];
}

class FiveDayForecastEntity extends Equatable {
  // NOTE: I've corrected this from CurrentWeatherEntity to CurrentForecastEntity to match the class name above.
  final List<CurrentForecastEntity> list;

  const FiveDayForecastEntity({required this.list});

  /// Factory constructor to create a FiveDayForecastEntity from a JSON response
  factory FiveDayForecastEntity.fromJson(Map<String, dynamic> json) {
    return FiveDayForecastEntity(
      list: List<CurrentForecastEntity>.from(
        json['list'].map((item) => CurrentForecastEntity.fromJson(item)),
      ),
    );
  }

  @override
  List<Object?> get props => [list];
}