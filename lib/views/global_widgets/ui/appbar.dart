import '../../../app/routes/app_export.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? leading;
  final double height;
  final bool centerTitle;
  final dynamic bgColor;
  final double? elevation;
  final bool showBackIcon;
  final List<Widget>? actions;

  const CustomAppbar({
    super.key,
    this.title,
    this.height = kToolbarHeight,
    this.centerTitle = true,
    this.bgColor,
    this.elevation,
    this.leading,
    this.showBackIcon = false,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title ?? Container(),
      shadowColor: Colors.grey,
      backgroundColor: bgColor,
      centerTitle: centerTitle,
      automaticallyImplyLeading: showBackIcon,
      leading: leading,
      elevation: elevation,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
