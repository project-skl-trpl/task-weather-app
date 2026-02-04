import 'package:get/get.dart';
import 'package:weather_app/bindings/home_binding.dart';
import 'package:weather_app/views/home_view.dart';
import 'package:weather_app/views/splash_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
  ];
}
