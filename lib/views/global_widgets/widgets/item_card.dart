import 'package:flutter/cupertino.dart';

import '../../../app/routes/app_export.dart';

class AppItemCard extends StatelessWidget {
  final Color? backgroundColor, btnBgColor;
  final double width, borderRadius;
  final int amount;
  final double? height, minHeight, maxHeight, minWidth, maxWidth;
  final String cardImage, cardHeading;

  const AppItemCard(
      {super.key,
      required this.cardImage,
      required this.cardHeading,
      required this.amount,
      this.btnBgColor,
      this.backgroundColor,
      this.height,
      this.minHeight,
      this.maxHeight,
      this.minWidth,
      this.maxWidth,
      this.width = 150,
      this.borderRadius = 20});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: width,
      height: height,
      constraints: BoxConstraints(
        minHeight: minHeight ?? 0,
        maxHeight: maxHeight ?? double.infinity,
        minWidth: minWidth ?? 0,
        maxWidth: maxWidth ?? double.infinity,
      ),
      decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(borderRadius)),
      child: Stack(
        children: [
          const Positioned(
              top: 0,
              right: 0,
              child: Icon(
                CupertinoIcons.heart,
                color: Color(0xFFF08626),
              )),
          Column(
            children: [
              ClipOval(
                child: SizedBox(
                  height: 80,
                  width: 80,
                  child: AppImage(
                    img: cardImage,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              AppText(
                text: cardHeading,
                size: 16,
                weight: 600,
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const AppSvgImage(
                        img: Assets.imagesCurrencyIc,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      AppText(
                        text: amount,
                        color: const Color(0xFFF08626),
                        size: 18,
                      )
                    ],
                  ),
                  GestureDetector(
                    onTap: () => {},
                    child: Container(
                      height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                          color: btnBgColor,
                          borderRadius: BorderRadius.circular(40)),
                      child: const Icon(
                        Icons.add,
                        color: Color(0xFFF08626),
                        size: 18,
                      ),
                    ),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
