import '../../../app/routes/app_export.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText, isBorder;
  final bool enabled;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final EdgeInsets? contentPadding;
  final Icon? prefixIcon;
  final Widget? suffixIcon;
  final InputDecoration? decoration;
  final Function(String)? onSubmitted;
  final Function(String)? onChanged;
  final Color? fillColor;
  final double? borderRadius;
  final double width;

  const AppTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.maxLength,
    this.maxLines = 1,
    this.minLines,
    this.style,
    this.isBorder = true,
    this.hintStyle,
    this.contentPadding,
    this.prefixIcon,
    this.suffixIcon,
    this.decoration,
    this.onSubmitted,
    this.onChanged,
    this.fillColor,
    this.borderRadius,
    this.width = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    // Define the border radius
    final BorderRadius radius = BorderRadius.all(Radius.circular(borderRadius ?? 20));

    return SizedBox(
      width: width,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        obscureText: obscureText,
        enabled: enabled,
        maxLength: maxLength,
        maxLines: maxLines,
        minLines: minLines,
        style: style,
        enableSuggestions: true,
        cursorColor: const Color(0xFFFFA451),
        cursorErrorColor: Colors.red,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            fontFamily: FontConstants.cuprum,
            fontWeight: getFontWeight(500),
            fontSize: 16,
            letterSpacing: 0.2,
            decoration: TextDecoration.none,
          ),
          filled: true,
          fillColor: fillColor ?? const Color(0xFFFFA451).withOpacity(0.1),
          contentPadding: contentPadding,
          prefixIcon: prefixIcon,
          prefixStyle: const TextStyle(
            color: Color(0xFFFFA451),
          ),
          // Define borders based on isBorder, but always apply borderRadius
          enabledBorder: isBorder
              ? OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFFFA451)),
            borderRadius: radius,
          )
              : OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: radius,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFFFA451)),
            borderRadius: radius,
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: radius,
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.redAccent),
            borderRadius: radius,
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.withOpacity(0.5)),
            borderRadius: radius,
          ),
        ),
      ),
    );
  }
}
