class DataResponse {
  DataResponse({
    required this.location,
    required this.totalData,
    required this.forecast,
  });

  final String? location;
  final int? totalData;
  final List<Forecast> forecast;

  factory DataResponse.fromJson(Map<String, dynamic> json) {
    return DataResponse(
      location: json["location"],
      totalData: json["total_data"],
      forecast:
          json["forecast"] == null
              ? []
              : List<Forecast>.from(
                json["forecast"]!.map((x) => Forecast.fromJson(x)),
              ),
    );
  }

  Map<String, dynamic> toJson() => {
    "location": location,
    "total_data": totalData,
    "forecast": forecast.map((x) => x.toJson()).toList(),
  };
}

// class Forecast {
//   Forecast({
//     this.localDatetime,
//     this.temperature,
//     this.weather,
//     this.humidity,
//     this.windSpeed,
//     this.windDirection,
//   });

//   final DateTime? localDatetime;
//   final int? temperature;
//   final String? weather;
//   final int? humidity;
//   final double? windSpeed;
//   final String? windDirection;

//   factory Forecast.fromJson(Map<String, dynamic> json) {
//     return Forecast(
//       localDatetime: DateTime.tryParse(json["local_datetime"] ?? ""),
//       temperature: json["temperature"],
//       weather: json["weather"],
//       humidity: json["humidity"],
//       windSpeed: json["wind_speed"],
//       windDirection: json["wind_direction"],
//     );
//   }

//   Map<String, dynamic> toJson() => {
//     "local_datetime": localDatetime?.toIso8601String(),
//     "temperature": temperature,
//     "weather": weather,
//     "humidity": humidity,
//     "wind_speed": windSpeed,
//     "wind_direction": windDirection,
//   };
// }

class Forecast {
  Forecast({
    this.localDatetime,
    this.temperature,
    this.weather,
    this.humidity,
    this.windSpeed,
    this.windDirection,
  });

  final DateTime? localDatetime;
  final int? temperature;
  final String? weather;
  final int? humidity;
  final double? windSpeed;
  final String? windDirection;

  factory Forecast.fromJson(Map<String, dynamic> json) {
    return Forecast(
      localDatetime: DateTime.tryParse(json["local_datetime"] ?? ""),
      // PERBAIKAN: Gunakan casting num agar tidak error saat tipe data tertukar
      temperature: (json["temperature"] as num?)?.toInt(),
      weather: json["weather"]?.toString(),
      humidity: (json["humidity"] as num?)?.toInt(),
      windSpeed: (json["wind_speed"] as num?)?.toDouble(),
      windDirection: json["wind_direction"]?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    "local_datetime": localDatetime?.toIso8601String(),
    "temperature": temperature,
    "weather": weather,
    "humidity": humidity,
    "wind_speed": windSpeed,
    "wind_direction": windDirection,
  };
}
