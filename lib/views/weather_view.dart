import 'package:flutter/material.dart';

class WeatherView extends StatelessWidget {
  WeatherView({super.key});

  // ======================
  // Dummy data (HARDCODE)
  // ======================
  final String location = 'Kemayoran';
  final String date = 'Selasa, 3 Feb 2026';
  final int currentTemp = 29;
  final String currentWeather = 'Cerah Berawan';
  final int humidity = 68;
  final double windSpeed = 13;
  final String windDirection = 'NW';

  final List<Map<String, dynamic>> hourlyForecast = [
    {'time': '12:00', 'temp': 29, 'icon': Icons.wb_sunny},
    {'time': '15:00', 'temp': 28, 'icon': Icons.cloud},
    {'time': '18:00', 'temp': 25, 'icon': Icons.cloud},
    {'time': '21:00', 'temp': 25, 'icon': Icons.cloud},
    {'time': '00:00', 'temp': 24, 'icon': Icons.cloud},
  ];

  final List<Map<String, dynamic>> dailyForecast = [
    {'day': 'Rabu, 4 Feb', 'weather': 'Cerah Berawan', 'max': 28, 'min': 24},
    {'day': 'Kamis, 5 Feb', 'weather': 'Hujan Ringan', 'max': 26, 'min': 23},
    {'day': 'Jumat, 6 Feb', 'weather': 'Cerah', 'max': 27, 'min': 24},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff4f6fb),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ======================
              // HEADER
              // ======================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xff4facfe), Color(0xff00f2fe)],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(date, style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$currentTemp°',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 56,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              currentWeather,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.wb_cloudy,
                          size: 72,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ======================
              // INFO CARD
              // ======================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoCard('Humidity', '$humidity%', Icons.water_drop),
                  _infoCard('Wind', '$windSpeed km/h', Icons.air),
                  _infoCard('Direction', windDirection, Icons.explore),
                ],
              ),

              const SizedBox(height: 24),

              // ======================
              // HOURLY FORECAST
              // ======================
              const Text(
                'Forecast Per Jam',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: hourlyForecast.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final item = hourlyForecast[index];
                    return Container(
                      width: 80,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item['time']),
                          Icon(item['icon'], size: 28),
                          Text(
                            '${item['temp']}°',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // ======================
              // DAILY FORECAST
              // ======================
              const Text(
                'Forecast Harian',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),

              ...dailyForecast.map(
                (item) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['day'],
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['weather'],
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Text(
                        '${item['max']}° / ${item['min']}°',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ======================
  // SMALL INFO CARD
  // ======================
  Widget _infoCard(String title, String value, IconData icon) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, size: 24),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
