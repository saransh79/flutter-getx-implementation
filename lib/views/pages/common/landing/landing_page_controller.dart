import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../../app/routes/app_export.dart';

class LandingPageController extends GetxController {
  var title = 'Landing'.obs;
  late TextEditingController textController;
  RxString name = ''.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    textController = TextEditingController();

    // Add listener to update `name` when text changes
    textController.addListener(() {
      name.value = textController.text;
    });
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
