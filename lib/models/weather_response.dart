import 'package:weather_app/models/weather_forecast.dart';

class WeatherResponse {
  WeatherResponse({required this.status, required this.data});

  final String? status;
  final DataResponse? data;

  factory WeatherResponse.fromJson(Map<String, dynamic> json) {
    return WeatherResponse(
      status: json["status"],
      data: json["data"] == null ? null : DataResponse.fromJson(json["data"]),
    );
  }

  Map<String, dynamic> toJson() => {"status": status, "data": data?.toJson()};
}
