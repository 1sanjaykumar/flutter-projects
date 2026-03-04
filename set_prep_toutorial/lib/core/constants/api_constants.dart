abstract class ApiConstants{
  const ApiConstants();
  static const _baseUrl = 'https://api.openweathermap.org/data/2.5';

  static const getWeather = '$_baseUrl/weather';
}

abstract class ForcastConstants{
  const ForcastConstants();
  static const _baseUrl='https://pro.openweathermap.org/data/2.5';
  static const getForcast='$_baseUrl/forecast';
}