import '../../../app/routes/app_export.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies(){
    Get.lazyPut(()=>HomeController());
  }
}