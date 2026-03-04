// Import your corrected entity file. Adjust the path as needed.
import '../../domain/entities/weather_forcast_entity.dart';

// Each Model class extends its corresponding Entity class and adds a 'fromJson' factory.

class ForecastModel extends ForecastEntity {
   ForecastModel({
    required super.id,
    required super.main,
    required super.description,
    required super.icon,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      id: json['id'],
      main: json['main'],
      description: json['description'],
      icon: json['icon'],
    );
  }
}

class CloudModel extends CloudEntity {
  CloudModel({required super.all});

  factory CloudModel.fromJson(Map<String, dynamic> json) {
    return CloudModel(all: json['all']);
  }
}

class WindModel extends WindEntity {
  WindModel({
    required super.speed,
    required super.deg,
    required super.gust,
  });

  factory WindModel.fromJson(Map<String, dynamic> json) {
    return WindModel(
      speed: (json['speed'] as num).toDouble(),
      deg: json['deg'],
      gust: (json['gust'] as num? ?? 0.0).toDouble(), // Handles if 'gust' is missing
    );
  }
}

class MainForecastInfoModel extends MainForecastInfoEntity {
  const MainForecastInfoModel({
    required super.temp,
    required super.feelsLike,
    required super.tempMin,
    required super.tempMax,
    required super.pressure,
    required super.seaLevel,
    required super.grndLevel,
    required super.humidity,
    required super.tempKf,
  });

  factory MainForecastInfoModel.fromJson(Map<String, dynamic> json) {
    return MainForecastInfoModel(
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
}

class SysForecastModel extends SysForecastEntity {
  const SysForecastModel({required super.pod});

  factory SysForecastModel.fromJson(Map<String, dynamic> json) {
    return SysForecastModel(pod: json['pod']);
  }
}

class CurrentForecastModel extends CurrentForecastEntity {
  const CurrentForecastModel({
    required super.dt,
    required super.main,
    required super.weather,
    required super.clouds,
    required super.wind,
    required super.visibility,
    required super.pop,
    required super.sys,
    required super.dtTxt,
  });

  factory CurrentForecastModel.fromJson(Map<String, dynamic> json) {
    return CurrentForecastModel(
      dt: json['dt'],
      main: MainForecastInfoModel.fromJson(json['main']),
      weather: List<ForecastEntity>.from(
        json['weather'].map((item) => ForecastEntity.fromJson(item)),
      ),
      clouds: CloudModel.fromJson(json['clouds']),
      wind: WindModel.fromJson(json['wind']),
      visibility: json['visibility'],
      pop: (json['pop'] as num).toDouble(),
      sys: SysForecastModel.fromJson(json['sys']),
      dtTxt: json['dt_txt'],
    );
  }
}

class FiveDayForecastModel extends FiveDayForecastEntity {
  const FiveDayForecastModel({required super.list});

  factory FiveDayForecastModel.fromJson(Map<String, dynamic> json) {
    return FiveDayForecastModel(
      list: List<CurrentForecastModel>.from(
        json['list'].map((x) => CurrentForecastModel.fromJson(x)),
      ),
    );
  }
}