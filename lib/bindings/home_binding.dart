import 'package:get/get.dart';
import 'package:weather_app/controllers/weather_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WeatherController>(() => WeatherController());
  }
}
