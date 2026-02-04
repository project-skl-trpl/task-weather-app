import 'package:flutter/material.dart';
import 'package:weather_app/utils/app_colors.dart';

class DailyForecastList extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const DailyForecastList({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children:
          data.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.cardShadow,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['day'],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        item['weather'],
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                  Text(
                    '${item['max']}° / ${item['min']}°',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }
}
