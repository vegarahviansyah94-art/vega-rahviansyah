import 'package:get/get.dart';
import '../features/splash/splash_view.dart';
import '../features/splash/splash_binding.dart';
import '../features/login/login_view.dart';
import '../features/login/login_binding.dart';
import '../features/main/main_view.dart';
import '../features/main/main_binding.dart';
import 'app_routes.dart';

class AppPages {
  static const initial = Routes.splash;

  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.main,
      page: () => MainView(),
      binding: MainBinding(),
    ),
  ];
}
