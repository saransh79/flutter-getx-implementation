import 'package:getx_project/app/routes/app_export.dart';
import 'package:getx_project/app/routes/app_routes.dart';

class RouteGenerator {
  RouteGenerator._();

  static final routes = [
    GetPage(
        name: AppRoutes.landing,
        page: () => const LandingPage(),
        binding: LandingPageBinding()),
    GetPage(
        name: AppRoutes.home,
        page: () => const HomePage(),
        binding: HomeBinding())
  ];

  /// Unknown Pages Route
  static final unknownRoute = GetPage(
    name: AppRoutes.notFound,
    page: () => const NotFoundPage(),
  );
}
