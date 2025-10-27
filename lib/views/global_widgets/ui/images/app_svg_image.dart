import '../../../../app/routes/app_export.dart';

class AppSvgImage extends StatelessWidget {
  final String img;
  final double height, width;
  final BoxFit fit;

  const AppSvgImage({
    super.key,
    required this.img,
    this.width = 15,
    this.height = 15,
    this.fit = BoxFit.contain
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SvgPicture.asset(
          img,
          fit: fit,
        height: height,
        width: width,
      ),
    );
  }
}
