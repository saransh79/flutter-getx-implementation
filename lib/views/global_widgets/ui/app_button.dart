import '../../../app/routes/app_export.dart';

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? pressedColor;
  final Color? disabledColor;
  final Color? borderColor;
  final double? borderRadius, height, width;
  final EdgeInsets? padding;
  final double? elevation;
  final TextStyle? textStyle;
  final Widget? icon;
  final bool enabled;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.pressedColor,
    this.disabledColor,
    this.borderColor,
    this.borderRadius,
    this.height=50,
    this.width,
    this.padding,
    this.elevation,
    this.textStyle,
    this.icon,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          padding: padding,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.0),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
          textStyle: TextStyle(
            fontSize: 16,
            fontWeight: getFontWeight(600),
            letterSpacing: 0.3,
          )
        ),
        onPressed: enabled ? onPressed : null,
        child: icon == null
            ? Text(
                text,
                style: textStyle,
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  icon!,
                  const SizedBox(width: 8),
                  Text(
                    text,
                    style: textStyle,
                  ),
                ],
              ),
      ),
    );
  }
}
