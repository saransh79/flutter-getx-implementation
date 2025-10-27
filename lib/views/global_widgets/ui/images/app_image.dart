import '../../../../app/routes/app_export.dart';

class AppImage extends StatelessWidget {
  final String img;
  final double? height, width;
  final Color? color;
  final BoxFit? fit;
  final BlendMode? blendMode;

  const AppImage(
      {super.key,
      required this.img,
      this.width,
      this.height,
      this.color,
      this.fit,
      this.blendMode});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      img,
      height: height,
      width: width,
      color: color,
      fit: fit,
      colorBlendMode: blendMode,
    );
  }
}
