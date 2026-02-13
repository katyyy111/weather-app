import 'dart:math';

import 'package:weather_app/model/weather.dart';

abstract class WeatherRepository {
  Future<Weather> fetchWeather(String name);
}

class FakeWeatherRepository implements WeatherRepository {
  @override
  Future<Weather> fetchWeather(String name) {
    return Future.delayed(Duration(seconds: 1), () {
      final random = Random();

      if (random.nextBool()) {
        throw NetworkException();
      }

      return Weather(
        city: name,
        temperature: random.nextInt(40) + random.nextDouble(),
      );
    });
  }
}

class NetworkException implements Exception {}
