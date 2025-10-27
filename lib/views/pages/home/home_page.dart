import 'package:getx_project/views/global_widgets/widgets/item_card.dart';

import '../../../app/routes/app_export.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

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
      top: true,
      child: Scaffold(
        appBar: const CustomAppbar(
          leading: AppSvgImage(
            img: Assets.imagesHamburgerIc,
            height: 15,
            width: 15,
          ),
          actions: <Widget>[
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.shopping_basket,
                  color: Color(0xFFFFA451),
                ),
                AppText(
                  text: 'My basket',
                  size: 8,
                )
              ],
            ),
            SizedBox(
              width: 10,
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  text: textSpan(
                    'Hello ${controller.rootLandingController.name.value}, ',
                    children: [
                      textSpan(
                        'What fruit salad combo do you want today?',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: getFontWeight(500),
                          letterSpacing: 0.2,
                          color: const Color(
                            0xFF27214D,
                          ),
                          fontFamily: FontConstants.cuprum,
                        ),
                      )
                    ],
                    style: const TextStyle(
                      fontSize: 20,
                      color: Color(0xFF27214D),
                      fontFamily: FontConstants.cuprum,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppTextField(
                      controller: controller.textController,
                      width: 300,
                      hintText: 'Search for fruit salad combo',
                      hintStyle: TextStyle(
                        fontSize: 10,
                        color: const Color(0xFF86869E),
                        fontWeight: getFontWeight(500),
                        letterSpacing: 0.4,
                      ),
                      fillColor: const Color(0xFFF3F4F9),
                      isBorder: false,
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF86869E),
                        weight: 600,
                      ),
                    ),
                    const AppSvgImage(
                      img: Assets.imagesHamburger2Ic,
                      height: 20,
                      width: 20,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 30,
                ),
                const AppText(
                  text: 'Recommended Combo',
                  size: 25,
                  color: Color(0xFF27214D),
                  weight: 500,
                ),
                const SizedBox(
                  height: 20,
                ),
                _buildHorizontalList(controller),
              ],
            ),
          ),
        ),
      ));
}

Widget _buildHorizontalList(HomeController controller) {
  double maxHeight = 0;

  // Create a List to store GlobalKeys
  List<GlobalKey> keys =
      List.generate(controller.comboList.length, (index) => GlobalKey());

  return LayoutBuilder(
    builder: (context, constraints) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        for (var key in keys) {
          final renderBox =
              key.currentContext?.findRenderObject() as RenderBox?;
          if (renderBox != null) {
            final height = renderBox.size.height;
            if (height > maxHeight) {
              maxHeight = height;
            }
          }
        }
      });

      return SizedBox(
        height: maxHeight > 0 ? maxHeight : null,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.comboList.length,
          itemBuilder: (context, index) {
            final cardImage = controller.comboList[index]['img'];
            final amount = controller.comboList[index]['amount'];
            final cardHeading = controller.comboList[index]['heading'];

            return Container(
              key: keys[index],
              margin: EdgeInsets.only(
                right: index == controller.comboList.length - 1 ? 0.0 : 10.0,
              ),
              child: AppItemCard(
                cardImage: cardImage,
                cardHeading: cardHeading,
                amount: amount,
                btnBgColor: const Color(0xFFFFF2E7),
              ),
            );
          },
        ),
      );
    },
  );
}
