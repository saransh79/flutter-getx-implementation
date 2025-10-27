import '../../../app/routes/app_export.dart';

class HomeController extends GetxController {
  RxString title = 'Home'.obs, fruitName = ''.obs;
  List<Map<String, dynamic>> comboList = [
    {
      'heading': 'Honey lime combo',
      'img': Assets.imagesHoneyLimeImg,
      'amount': 2000,
    },
    {
      'heading': 'Berry mango combo',
      'img': Assets.imagesGlowingBerryFruit,
      'amount': 4000,
    },
    {
      'heading': 'Fruit salad combo',
      'img': Assets.imagesTropicalFruitSalad,
      'amount': 3000,
    },
    {
      'heading': 'Veg lime combo',
      'img': Assets.imagesHoneyLimeImg,
      'amount': 5000,
    },
  ].obs;

  late LandingPageController rootLandingController =
      Get.find<LandingPageController>();
  TextEditingController textController = TextEditingController();

  @override
  void onInit() {
    super.onInit();

    textController.addListener(() {
      fruitName.value = textController.text;
    });
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
