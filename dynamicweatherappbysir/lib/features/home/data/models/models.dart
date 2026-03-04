import '../../domain/entities/weatherentity.dart';

class CurrentWeatherModel extends CurrentWeatherEntity {
  const CurrentWeatherModel({
    required super.coord,
    required super.weather,
    required super.main,
    required super.visibility,
    required super.wind,
    required super.clouds,
    required super.dt,
    required super.sys,
    required super.timezone,
    required super.id,
    required super.name,
  });

  factory CurrentWeatherModel.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherModel(
      coord: CoordinatesModel.fromJson(json['coord'] ?? {}),
      weather: (json['weather'] as List<dynamic>?)
          ?.map((item) => WeatherModel.fromJson(item as Map<String, dynamic>))
          .toList() ??
          [],
      main: MainWeatherInfoModel.fromJson(json['main'] ?? {}),
      visibility: json['visibility'] as int? ?? 0,
      wind: WindModel.fromJson(json['wind'] ?? {}),
      clouds: CloudsModel.fromJson(json['clouds'] ?? {}),
      dt: json['dt'] as int? ?? 0,
      sys: SysModel.fromJson(json['sys'] ?? {}),
      timezone: json['timezone'] as int? ?? 0,
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'coord': (coord as CoordinatesModel).toJson(),
      'weather': (weather as List<WeatherModel>).map((item) => item.toJson()).toList(),
      'main': (main as MainWeatherInfoModel).toJson(),
      'visibility': visibility,
      'wind': (wind as WindModel).toJson(),
      'clouds': (clouds as CloudsModel).toJson(),
      'dt': dt,
      'sys': (sys as SysModel).toJson(),
      'timezone': timezone,
      'id': id,
      'name': name,
    };
  }
}

class CoordinatesModel extends CoordinatesEntity {
  const CoordinatesModel({
    required super.lon,
    required super.lat,
  });

  factory CoordinatesModel.fromJson(Map<String, dynamic> json) {
    return CoordinatesModel(
      lon: (json['lon'] as num?)?.toDouble() ?? 0.0,
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lon': lon,
      'lat': lat,
    };
  }
}

class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.id,
    required super.main,
    required super.description,
    required super.icon,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      id: json['id'] as int? ?? 0,
      main: json['main'] as String? ?? '',
      description: json['description'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'main': main,
      'description': description,
      'icon': icon,
    };
  }
}

class MainWeatherInfoModel extends MainWeatherInfoEntity {
  const MainWeatherInfoModel({
    required super.temp,
    required super.feelsLike,
    required super.tempMin,
    required super.tempMax,
    required super.pressure,
    required super.humidity,
  });

  factory MainWeatherInfoModel.fromJson(Map<String, dynamic> json) {
    return MainWeatherInfoModel(
      temp: (json['temp'] as num?)?.toDouble() ?? 0.0,
      feelsLike: (json['feels_like'] as num?)?.toDouble() ?? 0.0,
      tempMin: (json['temp_min'] as num?)?.toDouble() ?? 0.0,
      tempMax: (json['temp_max'] as num?)?.toDouble() ?? 0.0,
      pressure: json['pressure'] as int? ?? 0,
      humidity: json['humidity'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temp': temp,
      'feels_like': feelsLike,
      'temp_min': tempMin,
      'temp_max': tempMax,
      'pressure': pressure,
      'humidity': humidity,
    };
  }
}

class WindModel extends WindEntity {
  const WindModel({
    required super.speed,
    required super.deg,
    required super.gust,
  });

  factory WindModel.fromJson(Map<String, dynamic> json) {
    return WindModel(
      speed: (json['speed'] as num?)?.toDouble() ?? 0.0,
      deg: json['deg'] as int? ?? 0,
      gust: (json['gust'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'speed': speed,
      'deg': deg,
      'gust': gust,
    };
  }
}

class CloudsModel extends CloudsEntity {
  const CloudsModel({required super.all});

  factory CloudsModel.fromJson(Map<String, dynamic> json) {
    return CloudsModel(
      all: json['all'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'all': all,
    };
  }
}

class SysModel extends SysEntity {
  const SysModel({
    required super.country,
    required super.sunrise,
    required super.sunset,
  });

  factory SysModel.fromJson(Map<String, dynamic> json) {
    return SysModel(
      country: json['country'] as String? ?? '',
      sunrise: json['sunrise'] as int? ?? 0,
      sunset: json['sunset'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'sunrise': sunrise,
      'sunset': sunset,
    };
  }
}