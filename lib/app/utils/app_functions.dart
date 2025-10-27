import '../../main.dart';
import '../routes/app_export.dart';

hideKeyBoardFocus({bool hideOnlyKeyBoard = false, bool hideOnlyFocus = false}) {
  if (hideOnlyFocus) {
    FocusScope.of(applicationContext).unfocus();
    return;
  }

  if (hideOnlyKeyBoard) {
    FocusManager.instance.primaryFocus?.unfocus();
    return;
  }

  FocusManager.instance.primaryFocus?.unfocus();
  Get.focusScope!.unfocus();
}