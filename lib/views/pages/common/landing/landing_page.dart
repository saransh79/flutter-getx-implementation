import 'package:firebase_messaging/firebase_messaging.dart';

import '../../../../app/routes/app_export.dart';

class LandingPage extends GetView<LandingPageController> {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildScreen();
  }

  Widget _buildScreen() => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => hideKeyBoardFocus(),
        child: _buildBody(),
      );

  Widget _buildBody() => SafeArea(
      top: false,
      child: Scaffold(
          // appBar: CustomAppbar(
          //   title: AppText(text: controller.title),
          // ),
          body: SingleChildScrollView(
              child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [_buildHeader(), _buildForm()],
      ))));

  Widget _buildHeader() => Container(
      height: 500,
      width: double.infinity,
      alignment: Alignment.bottomCenter,
      padding: const EdgeInsets.all(40),
      decoration: const BoxDecoration(
        color: Color(0xFFFFA451),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const AppImage(
            img: Assets.imagesFruitsImg,
          ),
          const SizedBox(
            height: 20,
          ),
          ClipOval(
              child: Container(
                  width: double.infinity,
                  height: 15,
                  color: const Color(0xFFF08626)))
        ],
      ));

  Widget _buildForm() => Container(
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppText(
            text: 'What is your firstname?',
            size: 20,
            weight: 500,
            family: FontConstants.cuprum,
          ),
          const SizedBox(
            height: 10,
          ),
          AppTextField(
            controller: controller.textController,
            hintText: 'Enter your name.',
            // labelText: 'Name',
            prefixIcon: const Icon(
              Icons.search,
              color: Color(0xFFFFA451),
              weight: 600,
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          AppButton(
              text: 'Start Ordering',
              onPressed: () => {
                Get.offAndToNamed(AppRoutes.home)
              },
              width: double.infinity,
              backgroundColor: const Color(0xFFF08626),
              borderRadius: 20,
              textStyle: const TextStyle(
                color: Colors.white,
                letterSpacing: 0.4,
              )),
        ],
      ));
}
