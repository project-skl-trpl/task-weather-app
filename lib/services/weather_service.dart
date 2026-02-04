import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather_response.dart';
import 'package:weather_app/utils/constants.dart';

class WeatherService {
  static const String _baseUrl = Constants.baseUrl;

  Future<WeatherResponse> getWeather({
    double? lat = Constants.defaultLat,
    double? lon = Constants.defaultLon,
  }) async {
    try {
      // https://weather.ewalabs.com/api/v1?lat=-6.2088&lon=106.8456
      // https://weather.ewalabs.com/api/v1?lat=-6.2250&lon=106.9004
      final Map<String, dynamic> queryParams = {
        'lat': (lat ?? Constants.defaultLat).toString(),
        'lon': (lon ?? Constants.defaultLon).toString(),
      };
      final Uri uri = Uri.parse(_baseUrl).replace(queryParameters: queryParams);
      // print(uri);
      // final response = await http.get(uri);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        // print(response.body);
        return WeatherResponse.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load weather data');
      }
    } catch (e) {
      throw Exception('Failed to load weather data');
    }
  }
}
