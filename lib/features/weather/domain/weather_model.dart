class DayForecast {
  final DateTime date;
  final double maxTemp;
  final double minTemp;
  final double precipitation;
  final double windSpeed;
  final int weatherCode;

  const DayForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.precipitation,
    required this.windSpeed,
    required this.weatherCode,
  });

  String get weatherDescription {
    if (weatherCode == 0) return 'Clear sky';
    if (weatherCode <= 3) return 'Partly cloudy';
    if (weatherCode <= 49) return 'Foggy';
    if (weatherCode <= 59) return 'Drizzle';
    if (weatherCode <= 69) return 'Rain';
    if (weatherCode <= 79) return 'Snow';
    if (weatherCode <= 84) return 'Rain showers';
    if (weatherCode <= 99) return 'Thunderstorm';
    return 'Unknown';
  }

  String get weatherEmoji {
    if (weatherCode == 0) return '☀️';
    if (weatherCode <= 3) return '⛅';
    if (weatherCode <= 49) return '🌫️';
    if (weatherCode <= 59) return '🌦️';
    if (weatherCode <= 69) return '🌧️';
    if (weatherCode <= 79) return '❄️';
    if (weatherCode <= 84) return '🌧️';
    if (weatherCode <= 99) return '⛈️';
    return '🌡️';
  }

  /// Farming advisory based on conditions
  String get farmingAdvice {
    if (precipitation > 10) {
      return 'Heavy rain expected. Avoid spraying pesticides or fertilizers.';
    }
    if (precipitation > 2) {
      return 'Light rain expected. Good for irrigation planning.';
    }
    if (windSpeed > 30) {
      return 'Strong winds. Avoid spraying operations today.';
    }
    if (maxTemp > 38) {
      return 'Very hot day. Water crops early morning or evening.';
    }
    if (weatherCode == 0 && precipitation == 0) {
      return 'Clear day. Good conditions for field work and spraying.';
    }
    return 'Moderate conditions. Suitable for most farming activities.';
  }
}

class WeatherForecast {
  final double latitude;
  final double longitude;
  final List<DayForecast> days;
  final String locationName;

  const WeatherForecast({
    required this.latitude,
    required this.longitude,
    required this.days,
    this.locationName = 'Your Location',
  });

  WeatherForecast copyWith({String? locationName}) {
    return WeatherForecast(
      latitude: latitude,
      longitude: longitude,
      days: days,
      locationName: locationName ?? this.locationName,
    );
  }

  factory WeatherForecast.fromJson(Map<String, dynamic> json) {
    final daily = json['daily'] as Map<String, dynamic>;
    final dates = daily['time'] as List<dynamic>;
    final maxTemps = daily['temperature_2m_max'] as List<dynamic>;
    final minTemps = daily['temperature_2m_min'] as List<dynamic>;
    final precipitation = daily['precipitation_sum'] as List<dynamic>;
    final windSpeed = daily['windspeed_10m_max'] as List<dynamic>;
    final weatherCodes = daily['weathercode'] as List<dynamic>;

    final days = List.generate(dates.length, (i) {
      return DayForecast(
        date: DateTime.parse(dates[i] as String),
        maxTemp: (maxTemps[i] as num).toDouble(),
        minTemp: (minTemps[i] as num).toDouble(),
        precipitation: (precipitation[i] as num?)?.toDouble() ?? 0,
        windSpeed: (windSpeed[i] as num).toDouble(),
        weatherCode: weatherCodes[i] as int,
      );
    });

    return WeatherForecast(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      days: days,
    );
  }
}
