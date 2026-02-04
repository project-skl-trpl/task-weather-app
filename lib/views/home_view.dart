import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controllers/weather_controller.dart';
import 'package:weather_app/utils/app_colors.dart';
import 'package:weather_app/widgets/daily_forecast_list.dart';
import 'package:weather_app/widgets/hourly_forecast_list.dart';
import 'package:weather_app/widgets/weather_header.dart';
import 'package:weather_app/widgets/weather_info_card.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final WeatherController controller = Get.put(WeatherController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final weather = controller.weather.value;
          if (weather == null || weather.data == null) {
            return const Center(child: Text('No data'));
          }

          final location = weather.data!.location!;
          final forecasts = weather.data!.forecast;
          final current = forecasts.first;
          // print(location);
          // print(current.humidity);

          return RefreshIndicator(
            onRefresh: () => controller.getWeather(lat: -6.2250, lon: 106.9004),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// HEADER
                  WeatherHeader(
                    location: location,
                    date: _formatDate(current.localDatetime!.toString()),
                    temperature: current.temperature!,
                    weather: current.weather!,
                  ),

                  const SizedBox(height: 24),

                  /// INFO CARD
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      WeatherInfoCard(
                        title: 'Humidity',
                        value: '${current.humidity}%',
                        icon: Icons.water_drop,
                      ),
                      WeatherInfoCard(
                        title: 'Wind',
                        value: '${current.windSpeed} km/h',
                        icon: Icons.air,
                      ),
                      WeatherInfoCard(
                        title: 'Direction',
                        value: current.windDirection!,
                        icon: Icons.explore,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// FORECAST PER JAM
                  const Text(
                    'Forecast Per Jam',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),

                  HourlyForecastList(
                    data:
                        forecasts.take(6).map((e) {
                          return {
                            'time': _formatHour(e.localDatetime.toString()),
                            'temp': e.temperature!,
                            'icon': _mapWeatherIcon(e.weather),
                          };
                        }).toList(),
                  ),

                  const SizedBox(height: 24),

                  /// FORECAST HARIAN
                  const Text(
                    'Forecast Harian',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),

                  DailyForecastList(data: _buildDailyForecast(forecasts)),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

String _formatHour(String dateTime) {
  final dt = DateTime.parse(dateTime);
  return '${dt.hour.toString().padLeft(2, '0')}:00';
}

String _formatDate(String dateTime) {
  final dt = DateTime.parse(dateTime);
  return '${dt.day} Feb ${dt.year}';
}

IconData _mapWeatherIcon(String? weather) {
  switch (weather) {
    case 'Cerah':
      return Icons.wb_sunny;
    case 'Cerah Berawan':
      return Icons.wb_cloudy;
    case 'Hujan Ringan':
      return Icons.umbrella;
    default:
      return Icons.cloud;
  }
}

List<Map<String, dynamic>> _buildDailyForecast(List forecasts) {
  final Map<String, List> grouped = {};

  for (var item in forecasts) {
    final dt = item.localDatetime!;
    final dateKey =
        '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

    grouped.putIfAbsent(dateKey, () => []).add(item);
  }

  return grouped.entries.map((entry) {
    final temps = entry.value.map((e) => e.temperature!).toList();

    return {
      // 'day': entry.key,
      'day': _formatDay(entry.value.first.localDatetime!),
      'weather': entry.value.first.weather,
      'max': temps.reduce((a, b) => a > b ? a : b),
      'min': temps.reduce((a, b) => a < b ? a : b),
    };
  }).toList();
}

String _formatDay(DateTime dt) {
  const days = ['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'];
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  return '${days[dt.weekday % 7]}, ${dt.day} ${months[dt.month - 1]}';
}
