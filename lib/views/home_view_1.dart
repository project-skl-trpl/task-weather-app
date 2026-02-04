import 'package:flutter/material.dart';
import 'package:weather_app/utils/app_colors.dart';
import 'package:weather_app/widgets/daily_forecast_list.dart';
import 'package:weather_app/widgets/hourly_forecast_list.dart';
import 'package:weather_app/widgets/weather_header.dart';
import 'package:weather_app/widgets/weather_info_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeatherHeader(
                location: 'Kemayoran',
                date: 'Selasa, 3 Feb 2026',
                temperature: 29,
                weather: 'Cerah Berawan',
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  WeatherInfoCard(
                    title: 'Humidity',
                    value: '68%',
                    icon: Icons.water_drop,
                  ),
                  WeatherInfoCard(
                    title: 'Wind',
                    value: '13 km/h',
                    icon: Icons.air,
                  ),
                  WeatherInfoCard(
                    title: 'Direction',
                    value: 'NW',
                    icon: Icons.explore,
                  ),
                ],
              ),

              const SizedBox(height: 24),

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
                data: const [
                  {'time': '12:00', 'temp': 29, 'icon': Icons.wb_sunny},
                  {'time': '15:00', 'temp': 28, 'icon': Icons.cloud},
                  {'time': '18:00', 'temp': 25, 'icon': Icons.cloud},
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Forecast Harian',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),

              DailyForecastList(
                data: const [
                  {
                    'day': 'Rabu, 4 Feb',
                    'weather': 'Cerah Berawan',
                    'max': 28,
                    'min': 24,
                  },
                  {
                    'day': 'Kamis, 5 Feb',
                    'weather': 'Hujan Ringan',
                    'max': 26,
                    'min': 23,
                  },
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
