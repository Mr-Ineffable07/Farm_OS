import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/weather_provider.dart';
import '../domain/weather_model.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forecastAsync = ref.watch(weatherForecastProvider);

    return Scaffold(
      backgroundColor: FarmOSColors.cream,
      appBar: AppBar(
        title: Consumer(
          builder: (context, ref, _) {
            final forecast = ref.watch(weatherForecastProvider);
            final locationName = forecast.maybeWhen(
              data: (f) => f.locationName,
              orElse: () => 'Loading...',
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Weather Advisory'),
                Text(
                  locationName,
                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            );
          },
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(height: 3, color: FarmOSColors.amber),
        ),
      ),
      body: forecastAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: FarmOSColors.midGreen),
        ),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: FarmOSColors.grey),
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
            color: FarmOSColors.midGreen,
            onRefresh: () async => ref.refresh(weatherForecastProvider),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _TodayCard(day: forecast.days.first),
                const SizedBox(height: 20),
                const Text(
                  '5-Day Forecast',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: FarmOSColors.nearBlack,
                  ),
                ),
                const SizedBox(height: 12),
                ...forecast.days.map(
                  (day) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _ForecastRow(day: day),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _BottomNav(currentIndex: 2),
    );
  }
}

class _TodayCard extends StatelessWidget {
  final DayForecast day;
  const _TodayCard({required this.day});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [FarmOSColors.deepGreen, FarmOSColors.midGreen],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: FarmOSColors.deepGreen.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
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
                      'TODAY',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      day.weatherDescription,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(day.weatherEmoji, style: const TextStyle(fontSize: 52)),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _WeatherStat(
                  label: 'Max',
                  value: '${day.maxTemp.toStringAsFixed(0)}°C',
                  icon: Icons.thermostat,
                ),
                _WeatherStat(
                  label: 'Min',
                  value: '${day.minTemp.toStringAsFixed(0)}°C',
                  icon: Icons.thermostat_auto,
                ),
                _WeatherStat(
                  label: 'Rain',
                  value: '${day.precipitation.toStringAsFixed(1)}mm',
                  icon: Icons.water_drop,
                ),
                _WeatherStat(
                  label: 'Wind',
                  value: '${day.windSpeed.toStringAsFixed(0)} km/h',
                  icon: Icons.air,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Text('🌾', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      day.farmingAdvice,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FarmOSColors.lightGrey),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(
              _dayLabel,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: FarmOSColors.nearBlack,
                fontSize: 13,
              ),
            ),
          ),
          Text(day.weatherEmoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              day.weatherDescription,
              style: const TextStyle(fontSize: 13, color: FarmOSColors.grey),
            ),
          ),
          if (day.precipitation > 0)
            Row(
              children: [
                const Icon(Icons.water_drop, size: 13, color: Colors.blue),
                const SizedBox(width: 2),
                Text(
                  '${day.precipitation.toStringAsFixed(1)}mm',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          Text(
            '${day.minTemp.toStringAsFixed(0)}° / ${day.maxTemp.toStringAsFixed(0)}°',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: FarmOSColors.nearBlack,
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _WeatherStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 18, color: Colors.white70),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white60, fontSize: 11),
        ),
      ],
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  const _BottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: Colors.white,
        elevation: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;
            case 1:
              context.go('/equipment');
              break;
            case 2:
              context.go('/weather');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.agriculture_outlined),
            activeIcon: Icon(Icons.agriculture),
            label: 'Equipment',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wb_sunny_outlined),
            activeIcon: Icon(Icons.wb_sunny),
            label: 'Weather',
          ),
        ],
      ),
    );
  }
}
