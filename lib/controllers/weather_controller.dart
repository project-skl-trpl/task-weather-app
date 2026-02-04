import 'package:get/get.dart';
import 'package:weather_app/models/weather_response.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherController extends GetxController {
  final WeatherService _weatherService = WeatherService();

  // State
  final isLoading = false.obs;
  final weather = Rxn<WeatherResponse>();
  final error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getWeather();
  }

  Future<void> getWeather({double? lat, double? lon}) async {
    try {
      isLoading.value = true;
      error.value = '';

      final response = await _weatherService.getWeather(lat: lat, lon: lon);
      // print(response.data);
      weather.value = response;
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}

// class WeatherController extends GetxController {
//   final WeatherService _weatherService = WeatherService();

//   // Observables
//   final _isLoading = false.obs;
//   final _weatherDataResponse = <DataResponse>[].obs;
//   final _error = ''.obs;

//   // Getters
//   bool get isLoading => _isLoading.value;
//   List<DataResponse> get weatherDataResponse => _weatherDataResponse;
//   String get error => _error.value;

//   void onInit() {
//     super.onInit();
//     getWeather();
//   }

//   Future<void> getWeather({double? lat, double? lon}) async {
//     try {
//       _isLoading.value = true;
//       _error.value = '';

//       final response = await _weatherService.getWeather();
//       // _weatherDataResponse.value = response.data;
//       if (response.data != null) {
//         _weatherDataResponse.value = [response.data!]; // Masukkan ke dalam List
//       }
//     } catch (e) {
//       _error.value = e.toString();
//     } finally {
//       _isLoading.value = false;
//     }
//   }
// }
