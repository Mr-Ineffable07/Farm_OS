import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/weather_provider.dart';
import '../domain/weather_model.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forecastAsync = ref.watch(weatherForecastProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Weather Advisory'),
            Text(
              'Pune District',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: forecastAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              const Text('Could not load weather data.'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.refresh(weatherForecastProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (forecast) {
          return RefreshIndicator(
            onRefresh: () async => ref.refresh(weatherForecastProvider),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Today's highlight card
                _TodayCard(day: forecast.days!.first),
                const SizedBox(height: 16),
                const Text(
                  '5-Day Forecast',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...forecast.days!.map((day) => _ForecastRow(day: day)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  final DayForecast day;
  const _TodayCard({required this.day});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Today',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    Text(
                      day.weatherDescription,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(day.weatherEmoji, style: const TextStyle(fontSize: 48)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _WeatherStat(
                  icon: Icons.thermostat,
                  label: 'Max',
                  value: '${day.maxTemp.toStringAsFixed(0)}°C',
                ),
                _WeatherStat(
                  icon: Icons.thermostat_auto,
                  label: 'Min',
                  value: '${day.minTemp.toStringAsFixed(0)}°C',
                ),
                _WeatherStat(
                  icon: Icons.water_drop,
                  label: 'Rain',
                  value: '${day.precipitation.toStringAsFixed(1)}mm',
                ),
                _WeatherStat(
                  icon: Icons.air,
                  label: 'Wind',
                  value: '${day.windSpeed.toStringAsFixed(0)}km/h',
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.agriculture, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      day.farmingAdvice,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ForecastRow extends StatelessWidget {
  final DayForecast day;
  const _ForecastRow({required this.day});

  String get _dayLabel {
    final now = DateTime.now();
    final diff = day.date
        .difference(DateTime(now.year, now.month, now.day))
        .inDays;
    if (diff == 0) return 'Today';
    if (diff == 1) return 'Tomorrow';
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[day.date.weekday - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 80,
              child: Text(
                _dayLabel,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            Text(day.weatherEmoji, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                day.weatherDescription,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
            if (day.precipitation > 0)
              Row(
                children: [
                  const Icon(Icons.water_drop, size: 14, color: Colors.blue),
                  const SizedBox(width: 2),
                  Text(
                    '${day.precipitation.toStringAsFixed(1)}mm',
                    style: const TextStyle(fontSize: 12, color: Colors.blue),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            Text(
              '${day.minTemp.toStringAsFixed(0)}° / ${day.maxTemp.toStringAsFixed(0)}°',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.green),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}
