import 'package:getx_project/app/routes/route_generator.dart';
import 'package:getx_project/data/services/firebase-service.dart';

import 'app/routes/app_export.dart';

final navigatorKey = GlobalKey<NavigatorState>();
BuildContext applicationContext = navigatorKey.currentContext!;

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // FireBaseService().onInit();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.landing,
      getPages: RouteGenerator.routes,
      unknownRoute: RouteGenerator.unknownRoute,
    );
  }
}

