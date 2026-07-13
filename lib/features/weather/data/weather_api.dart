import 'package:dio/dio.dart';
import '../domain/weather_model.dart';

class WeatherApi {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.open-meteo.com/v1',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
  );

  Future<WeatherForecast> getForecast({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get(
      '/forecast',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'daily': [
          'temperature_2m_max',
          'temperature_2m_min',
          'precipitation_sum',
          'windspeed_10m_max',
          'weathercode',
        ].join(','),
        'timezone': 'Asia/Kolkata',
        'forecast_days': 5,
      },
    );
    return WeatherForecast.fromJson(response.data as Map<String, dynamic>);
  }
}