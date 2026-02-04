import 'package:flutter/material.dart';
import 'package:weather_app/utils/app_colors.dart';

class WeatherHeader extends StatelessWidget {
  final String location;
  final String date;
  final int temperature;
  final String weather;

  const WeatherHeader({
    super.key,
    required this.location,
    required this.date,
    required this.temperature,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppColors.sunnyGradient,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            location,
            style: const TextStyle(
              color: AppColors.textLight,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(date, style: const TextStyle(color: AppColors.textMuted)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$temperature°',
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    weather,
                    style: const TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const Icon(Icons.wb_cloudy, size: 72, color: AppColors.textLight),
            ],
          ),
        ],
      ),
    );
  }
}
