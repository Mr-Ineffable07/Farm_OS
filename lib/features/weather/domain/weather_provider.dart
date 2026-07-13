import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';

import 'weather_model.dart';

Future<Position> _determinePosition() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    throw Exception('Location services are disabled.');
  }

  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied.');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception('Location permission permanently denied.');
  }

  return await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.low,
      timeLimit: Duration(seconds: 10),
    ),
  );
}

final weatherForecastProvider = FutureProvider<WeatherForecast>((ref) async {
  double latitude;
  double longitude;
  String locationName;

  try {
    final position = await _determinePosition();
    debugPrint(
      "Latitude: ${position.latitude}, Longitude: ${position.longitude}",
    );

    latitude = position.latitude;
    longitude = position.longitude;

    final locationResponse = await Dio().get(
      'https://nominatim.openstreetmap.org/reverse',
      queryParameters: {'format': 'jsonv2', 'lat': latitude, 'lon': longitude},
      options: Options(headers: {'User-Agent': 'FarmOS/1.0'}),
    );

    final address = locationResponse.data['address'];

    final locality =
        address['suburb'] ??
        address['neighbourhood'] ??
        address['village'] ??
        address['town'] ??
        address['city'] ??
        address['county'] ??
        'Unknown';

    final city = address['city'] ?? address['town'] ?? '';

    final state = address['state'] ?? '';

    locationName = "$locality, $city";
  } catch (e, stackTrace) {
    debugPrint("========== WEATHER ERROR ==========");
    debugPrint(e.toString());
    debugPrint(stackTrace.toString());

    latitude = 18.5204;
    longitude = 73.8567;
    locationName = 'Pune District (default)';
  }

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
      'latitude': latitude,
      'longitude': longitude,
      'daily':
          'temperature_2m_max,temperature_2m_min,precipitation_sum,windspeed_10m_max,weathercode',
      'timezone': 'Asia/Kolkata',
      'forecast_days': 5,
    },
  );

  final forecast = WeatherForecast.fromJson(
    response.data as Map<String, dynamic>,
  );
  return forecast.copyWith(locationName: locationName);
});
