import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'weather_model.dart';

final weatherForecastProvider = FutureProvider<WeatherForecast>((ref) async {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.open-meteo.com/v1',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  final response = await dio.get(
    '/forecast',
    queryParameters: {
      'latitude': 18.5204,
      'longitude': 73.8567,
      'daily':
          'temperature_2m_max,temperature_2m_min,precipitation_sum,windspeed_10m_max,weathercode',
      'timezone': 'Asia/Kolkata',
      'forecast_days': 5,
    },
  );

  return WeatherForecast.fromJson(response.data as Map<String, dynamic>);
});
