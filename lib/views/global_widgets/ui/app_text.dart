import '../../../app/routes/app_export.dart';

class AppText extends StatelessWidget {
  final dynamic text;
  final double size;
  final int weight;
  final Color? color;
  final double? letterSpacing;
  final TextAlign? align;
  final String family;

  const AppText(
      {super.key,
      required this.text,
      this.size = 14,
      this.weight = 400,
      this.letterSpacing,
      this.align,
        this.color,
      this.family = 'cuprum'});

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toString(),
      style: TextStyle(
          fontSize: size,
          color: color,
          fontWeight: getFontWeight(weight),
          letterSpacing: letterSpacing ?? 0,
          fontFamily: family),
      textAlign: align ?? TextAlign.left,
      maxLines: null,
    );
  }
}
